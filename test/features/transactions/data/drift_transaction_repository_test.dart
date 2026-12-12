import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ledgex/core/database/app_database.dart';
import 'package:ledgex/core/domain/finance_enums.dart';
import 'package:ledgex/core/utils/month_range.dart';
import 'package:ledgex/features/accounts/data/drift_account_repository.dart';
import 'package:ledgex/features/accounts/domain/account.dart';
import 'package:ledgex/features/categories/data/drift_category_repository.dart';
import 'package:ledgex/features/transactions/data/drift_transaction_repository.dart';
import 'package:ledgex/features/transactions/domain/transaction.dart';
import 'package:ledgex/features/transactions/domain/transaction_exceptions.dart';

void main() {
  late AppDatabase db;
  late DriftTransactionRepository repo;
  late DriftAccountRepository accounts;
  late DriftCategoryRepository categories;
  late String cash;
  late String bca;
  late String food;
  late String transport;
  late String salary;

  final dec = MonthRange.of(DateTime(2026, 12));

  setUp(() async {
    db = AppDatabase(NativeDatabase.memory());
    repo = DriftTransactionRepository(db);
    accounts = DriftAccountRepository(db);
    categories = DriftCategoryRepository(db);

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

  TransactionDraft expense(int amount, DateTime date, {String? category}) =>
      TransactionDraft(
        type: TransactionType.expense,
        amount: amount,
        date: date,
        accountId: cash,
        categoryId: category ?? food,
      );

  Matcher invalid(TransactionInvalidReason reason) => throwsA(
    isA<InvalidTransactionException>().having(
      (e) => e.reason,
      'reason',
      reason,
    ),
  );

  group('create & read', () {
    test('lists month transactions newest first with joined names', () async {
      await repo.createTransaction(expense(20000, DateTime(2026, 12, 1, 9)));
      await repo.createTransaction(
        TransactionDraft(
          type: TransactionType.transfer,
          amount: 50000,
          date: DateTime(2026, 12, 3),
          accountId: bca,
          toAccountId: cash,
          note: '  tarik tunai ',
        ),
      );
      // Bulan lain tidak ikut.
      await repo.createTransaction(expense(1, DateTime(2026, 11, 30, 23)));

      final list = await repo.watchTransactions(dec).first;
      expect(list, hasLength(2));
      expect(list.first.type, TransactionType.transfer);
      expect(list.first.accountName, 'BCA');
      expect(list.first.toAccountName, 'Tunai');
      expect(list.first.note, 'tarik tunai');
      expect(list.last.categoryName, 'Makan & Minum');
      expect(list.last.categoryIcon, 'restaurant');
      expect(list.last.date, DateTime(2026, 12, 1, 9));
    });

    test(
      'ties on date are ordered by insertion, same in every query',
      () async {
        final date = DateTime(2026, 12, 5, 9);
        final first = await repo.createTransaction(expense(1000, date));
        final second = await repo.createTransaction(expense(2000, date));

        final month = await repo.watchTransactions(dec).first;
        final recent = await repo.watchRecent(2).first;
        expect(month.map((t) => t.id), [second, first]);
        expect(recent.map((t) => t.id), [second, first]);
      },
    );

    test('allTransactions: every month, oldest first, no deleted', () async {
      final late = await repo.createTransaction(
        expense(3000, DateTime(2026, 12, 9)),
      );
      final early = await repo.createTransaction(
        expense(1000, DateTime(2025, 1, 1)),
      );
      final deleted = await repo.createTransaction(
        expense(2000, DateTime(2026, 6, 1)),
      );
      await repo.deleteTransaction(deleted);

      final all = await repo.allTransactions();
      expect(all.map((t) => t.id), [early, late]);
    });

    test('watchRecent returns the latest N across months', () async {
      for (var day = 1; day <= 5; day++) {
        await repo.createTransaction(
          expense(day * 1000, DateTime(2026, 11, day)),
        );
      }
      final recent = await repo.watchRecent(3).first;
      expect(recent.map((t) => t.amount), [5000, 4000, 3000]);
    });

    test('updates balances of affected accounts', () async {
      await repo.createTransaction(
        TransactionDraft(
          type: TransactionType.income,
          amount: 100000,
          date: DateTime(2026, 12, 1),
          accountId: cash,
          categoryId: salary,
        ),
      );
      await repo.createTransaction(
        TransactionDraft(
          type: TransactionType.transfer,
          amount: 30000,
          date: DateTime(2026, 12, 2),
          accountId: cash,
          toAccountId: bca,
        ),
      );
      final balances = {
        for (final a in await accounts.watchAccounts().first) a.name: a.balance,
      };
      expect(balances, {'Tunai': 70000, 'BCA': 30000});
    });
  });

  group('validation', () {
    test('rejects category of the wrong type', () async {
      await expectLater(
        repo.createTransaction(
          expense(1000, DateTime(2026, 12, 1), category: salary),
        ),
        invalid(TransactionInvalidReason.categoryUnavailable),
      );
    });

    test('rejects deleted account and deleted category', () async {
      await accounts.deleteAccount(bca);
      await expectLater(
        repo.createTransaction(
          expense(1000, DateTime(2026, 12, 1)).copyWith(accountId: bca),
        ),
        invalid(TransactionInvalidReason.accountUnavailable),
      );

      await categories.deleteCategory(transport);
      await expectLater(
        repo.createTransaction(
          expense(1000, DateTime(2026, 12, 1), category: transport),
        ),
        invalid(TransactionInvalidReason.categoryUnavailable),
      );
    });

    test('update may keep its own deleted category', () async {
      final id = await repo.createTransaction(
        expense(1000, DateTime(2026, 12, 1), category: transport),
      );
      await categories.deleteCategory(transport);

      await repo.updateTransaction(
        id,
        expense(2500, DateTime(2026, 12, 1), category: transport),
      );
      final updated = await repo.watchTransaction(id).first;
      expect(updated?.amount, 2500);
      expect(updated?.categoryName, 'Transportasi');
    });

    test('rejects structural errors', () async {
      await expectLater(
        repo.createTransaction(expense(0, DateTime(2026, 12, 1))),
        invalid(TransactionInvalidReason.nonPositiveAmount),
      );
    });
  });

  group('summary', () {
    test('sums income/expense per category, ignoring transfers', () async {
      await repo.createTransaction(expense(30000, DateTime(2026, 12, 1)));
      await repo.createTransaction(expense(20000, DateTime(2026, 12, 2)));
      await repo.createTransaction(
        expense(70000, DateTime(2026, 12, 3), category: transport),
      );
      await repo.createTransaction(
        TransactionDraft(
          type: TransactionType.income,
          amount: 200000,
          date: DateTime(2026, 12, 1),
          accountId: cash,
          categoryId: salary,
        ),
      );
      await repo.createTransaction(
        TransactionDraft(
          type: TransactionType.transfer,
          amount: 99999,
          date: DateTime(2026, 12, 4),
          accountId: cash,
          toAccountId: bca,
        ),
      );
      final deleted = await repo.createTransaction(
        expense(5000, DateTime(2026, 12, 5)),
      );
      await repo.deleteTransaction(deleted);

      final s = await repo.watchSummary(dec).first;
      expect(s.income, 200000);
      expect(s.expense, 120000);
      expect(s.net, 80000);
      expect(s.expenseByCategory.map((c) => (c.name, c.amount)), [
        ('Transportasi', 70000),
        ('Makan & Minum', 50000),
      ]);
      expect(s.incomeByCategory.single.name, 'Gaji');
    });

    test('empty month', () async {
      final s = await repo.watchSummary(dec).first;
      expect(s.isEmpty, isTrue);
    });
  });

  group('delete & restore', () {
    test('soft deletes and restores', () async {
      final id = await repo.createTransaction(
        expense(1000, DateTime(2026, 12, 1)),
      );
      await repo.deleteTransaction(id);
      expect(await repo.watchTransaction(id).first, isNull);
      expect(await repo.watchTransactions(dec).first, isEmpty);

      await repo.restoreTransaction(id);
      expect(await repo.watchTransaction(id).first, isNotNull);
    });

    test('refuses to restore when its account was deleted', () async {
      final id = await repo.createTransaction(
        expense(1000, DateTime(2026, 12, 1)).copyWith(accountId: bca),
      );
      await repo.deleteTransaction(id);
      await accounts.deleteAccount(bca);

      await expectLater(
        repo.restoreTransaction(id),
        invalid(TransactionInvalidReason.accountUnavailable),
      );
    });

    test('throws for unknown ids', () async {
      await expectLater(
        repo.deleteTransaction('nope'),
        throwsA(isA<TransactionNotFoundException>()),
      );
    });
  });
}
