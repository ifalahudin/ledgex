import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ledgex/core/database/app_database.dart';
import 'package:ledgex/core/domain/finance_enums.dart';
import 'package:ledgex/core/utils/month_range.dart';
import 'package:ledgex/features/accounts/data/drift_account_repository.dart';
import 'package:ledgex/features/accounts/domain/account.dart';
import 'package:ledgex/features/budget/data/drift_budget_repository.dart';
import 'package:ledgex/features/budget/domain/budget.dart';
import 'package:ledgex/features/budget/domain/budget_exceptions.dart';
import 'package:ledgex/features/categories/data/drift_category_repository.dart';
import 'package:ledgex/features/transactions/data/drift_transaction_repository.dart';
import 'package:ledgex/features/transactions/domain/transaction.dart';

void main() {
  late AppDatabase db;
  late DriftBudgetRepository repo;
  late DriftTransactionRepository transactions;
  late DriftCategoryRepository categories;
  late String cash;
  late String bca;
  late String food;
  late String transport;
  late String salary;

  final dec = MonthRange.of(DateTime(2026, 12));
  final nov = dec.previous;

  setUp(() async {
    db = AppDatabase(NativeDatabase.memory());
    repo = DriftBudgetRepository(db);
    transactions = DriftTransactionRepository(db);
    categories = DriftCategoryRepository(db);
    final accounts = DriftAccountRepository(db);

    cash = (await accounts.watchAccounts().first).single.id;
    bca = await accounts.createAccount(
      const AccountDraft(name: 'BCA', type: AccountType.bank),
    );
    final expense = await categories
        .watchCategories(CategoryType.expense)
        .first;
    food = expense.singleWhere((c) => c.name == 'Makan & Minum').id;
    transport = expense.singleWhere((c) => c.name == 'Transportasi').id;
    salary = (await categories.watchCategories(CategoryType.income).first)
        .singleWhere((c) => c.name == 'Gaji')
        .id;
  });
  tearDown(() => db.close());

  Future<String> spend(int amount, DateTime date, String category) =>
      transactions.createTransaction(
        TransactionDraft(
          type: TransactionType.expense,
          amount: amount,
          date: date,
          accountId: cash,
          categoryId: category,
        ),
      );

  Future<String> budget(int amount, {String? category, MonthRange? month}) =>
      repo.createBudget(
        BudgetDraft(month: month ?? dec, categoryId: category, amount: amount),
      );

  Matcher invalid(BudgetInvalidReason reason) => throwsA(
    isA<InvalidBudgetException>().having((e) => e.reason, 'reason', reason),
  );

  group('spent & remaining', () {
    test('total counts only active expenses of that month', () async {
      await budget(1000000);
      await spend(300000, DateTime(2026, 12, 1), food);
      await spend(200000, DateTime(2026, 12, 31, 23, 59), transport);
      // Tidak dihitung: bulan lain, dihapus, pemasukan, transfer.
      await spend(999, DateTime(2026, 11, 30, 23, 59), food);
      await spend(999, DateTime(2027), food);
      final deleted = await spend(999, DateTime(2026, 12, 2), food);
      await transactions.deleteTransaction(deleted);
      await transactions.createTransaction(
        TransactionDraft(
          type: TransactionType.income,
          amount: 5000000,
          date: DateTime(2026, 12, 1),
          accountId: cash,
          categoryId: salary,
        ),
      );
      await transactions.createTransaction(
        TransactionDraft(
          type: TransactionType.transfer,
          amount: 400000,
          date: DateTime(2026, 12, 1),
          accountId: cash,
          toAccountId: bca,
        ),
      );

      final total = (await repo.watchMonthlyBudget(dec).first).total;
      expect(total?.spent, 500000);
      expect(total?.progress.remaining, 500000);
    });

    test('category budget counts only its category', () async {
      await budget(100000, category: food);
      await spend(60000, DateTime(2026, 12, 1), food);
      await spend(70000, DateTime(2026, 12, 1), transport);

      final m = await repo.watchMonthlyBudget(dec).first;
      expect(m.total, isNull);
      final foodBudget = m.categories.single;
      expect(foodBudget.categoryName, 'Makan & Minum');
      expect(foodBudget.spent, 60000);
    });

    test('stream updates when a transaction is added', () async {
      await budget(100000);
      final stream = repo.watchMonthlyBudget(dec);
      final expectation = expectLater(
        stream.map((m) => m.total?.progress.remaining),
        emitsInOrder([100000, 10000]),
      );
      await Future<void>.delayed(Duration.zero);
      await spend(90000, DateTime(2026, 12, 3), food);
      await expectation;
    });

    test('categories follow category sort order; flags allocation', () async {
      await budget(100000);
      await budget(80000, category: transport);
      await budget(50000, category: food);

      final m = await repo.watchMonthlyBudget(dec).first;
      expect(m.categories.map((b) => b.categoryName), [
        'Makan & Minum',
        'Transportasi',
      ]);
      expect(m.allocated, 130000);
      expect(m.overAllocated, isTrue);
      expect(m.budgetedCategoryIds, {food, transport});
    });
  });

  group('create & update', () {
    test('rejects duplicates for the same period', () async {
      await budget(1000);
      await budget(1000, category: food);
      await expectLater(
        budget(2000),
        throwsA(isA<BudgetAlreadySetException>()),
      );
      await expectLater(
        budget(2000, category: food),
        throwsA(isA<BudgetAlreadySetException>()),
      );
      // Bulan lain boleh.
      await budget(2000, month: nov);
    });

    test('validates amount and category', () async {
      await expectLater(
        budget(0),
        invalid(BudgetInvalidReason.nonPositiveAmount),
      );
      await expectLater(
        budget(1000, category: salary),
        invalid(BudgetInvalidReason.categoryUnavailable),
      );
      await categories.deleteCategory(transport);
      await expectLater(
        budget(1000, category: transport),
        invalid(BudgetInvalidReason.categoryUnavailable),
      );
    });

    test('updates amount', () async {
      final id = await budget(1000);
      await repo.updateBudget(id, 2500);
      expect((await repo.watchBudget(id).first)?.limit, 2500);
      await expectLater(
        repo.updateBudget(id, -1),
        invalid(BudgetInvalidReason.nonPositiveAmount),
      );
    });
  });

  group('delete & restore', () {
    test('soft deletes and restores', () async {
      final id = await budget(1000, category: food);
      await repo.deleteBudget(id);
      expect(await repo.watchBudget(id).first, isNull);
      expect((await repo.watchMonthlyBudget(dec).first).isEmpty, isTrue);

      // Periode yang kosong lagi boleh diisi ulang.
      final replacement = await budget(5000, category: food);
      await expectLater(
        repo.restoreBudget(id),
        throwsA(isA<BudgetAlreadySetException>()),
      );

      await repo.deleteBudget(replacement);
      await repo.restoreBudget(id);
      expect((await repo.watchBudget(id).first)?.limit, 1000);
    });

    test('throws for unknown ids', () async {
      await expectLater(
        repo.deleteBudget('nope'),
        throwsA(isA<BudgetNotFoundException>()),
      );
    });
  });

  group('copyFromPreviousMonth', () {
    test('copies active budgets, skipping filled and deleted ones', () async {
      await budget(3000000, month: nov);
      await budget(800000, category: food, month: nov);
      await budget(300000, category: transport, month: nov);
      final gone = await budget(1, category: food, month: nov.previous);
      expect(gone, isNotEmpty); // bulan lain tidak ikut tersalin

      await categories.deleteCategory(transport);
      await budget(900000, category: food); // sudah terisi di Desember

      expect(await repo.watchBudgetCount(nov).first, 3);
      final copied = await repo.copyFromPreviousMonth(dec);
      expect(copied, 1);

      final m = await repo.watchMonthlyBudget(dec).first;
      expect(m.total?.limit, 3000000);
      expect(m.categories.single.limit, 900000);
      expect(await repo.watchBudgetCount(dec).first, 2);
    });
  });
}
