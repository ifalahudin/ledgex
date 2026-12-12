import 'package:drift/drift.dart' hide isNull, isNotNull;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ledgex/core/database/app_database.dart';
import 'package:ledgex/core/domain/finance_enums.dart';
import 'package:ledgex/features/accounts/data/drift_account_repository.dart';
import 'package:ledgex/features/accounts/domain/account.dart';
import 'package:ledgex/features/accounts/domain/account_exceptions.dart';

void main() {
  late AppDatabase db;
  late DriftAccountRepository repo;

  setUp(() {
    db = AppDatabase(NativeDatabase.memory());
    repo = DriftAccountRepository(db);
  });
  tearDown(() => db.close());

  Future<List<Account>> accounts() => repo.watchAccounts().first;
  Future<Account> accountNamed(String name) async =>
      (await accounts()).singleWhere((a) => a.name == name);

  Future<String> categoryId(CategoryType type) async {
    final rows = await (db.select(
      db.categories,
    )..where((c) => c.type.equalsValue(type))).get();
    return rows.first.id;
  }

  Future<String> addTx(
    TransactionType type,
    int amount,
    String accountId, {
    String? toAccountId,
  }) async {
    final category = switch (type) {
      TransactionType.income => await categoryId(CategoryType.income),
      TransactionType.expense => await categoryId(CategoryType.expense),
      TransactionType.transfer => null,
    };
    final row = await db
        .into(db.transactions)
        .insertReturning(
          TransactionsCompanion.insert(
            type: type,
            amount: amount,
            date: DateTime(2026, 12, 1),
            accountId: accountId,
            toAccountId: Value(toAccountId),
            categoryId: Value(category),
          ),
        );
    return row.id;
  }

  group('balance', () {
    test('equals initial balance when there are no transactions', () async {
      await repo.createAccount(
        const AccountDraft(
          name: 'BCA',
          type: AccountType.bank,
          initialBalance: 1000000,
        ),
      );
      expect((await accountNamed('BCA')).balance, 1000000);
      expect((await accountNamed('Tunai')).balance, 0);
    });

    test('adds income, subtracts expense, and moves transfers', () async {
      final bca = await repo.createAccount(
        const AccountDraft(
          name: 'BCA',
          type: AccountType.bank,
          initialBalance: 1000000,
        ),
      );
      final cash = (await accountNamed('Tunai')).id;

      await addTx(TransactionType.income, 500000, bca);
      await addTx(TransactionType.expense, 200000, bca);
      await addTx(TransactionType.transfer, 300000, bca, toAccountId: cash);
      await addTx(TransactionType.expense, 50000, cash);

      expect((await accountNamed('BCA')).balance, 1000000);
      expect((await accountNamed('Tunai')).balance, 250000);
      expect((await accounts()).totalBalance, 1250000);
    });

    test('ignores soft-deleted transactions', () async {
      final cash = (await accountNamed('Tunai')).id;
      final txId = await addTx(TransactionType.expense, 10000, cash);
      await (db.update(db.transactions)..where((t) => t.id.equals(txId))).write(
        TransactionsCompanion(deletedAt: Value(DateTime.now())),
      );

      expect((await accountNamed('Tunai')).balance, 0);
    });

    test('supports negative initial balance', () async {
      await repo.createAccount(
        const AccountDraft(
          name: 'Kartu Kredit',
          type: AccountType.other,
          initialBalance: -750000,
        ),
      );
      expect((await accountNamed('Kartu Kredit')).balance, -750000);
    });
  });

  group('create / update', () {
    test('trims and collapses whitespace in the name', () async {
      await repo.createAccount(
        const AccountDraft(name: '  Bank   Jago ', type: AccountType.bank),
      );
      expect((await accounts()).map((a) => a.name), contains('Bank Jago'));
    });

    test('rejects empty name', () {
      expect(
        () => repo.createAccount(
          const AccountDraft(name: '   ', type: AccountType.bank),
        ),
        throwsArgumentError,
      );
    });

    test('rejects duplicate name, case-insensitive', () async {
      await expectLater(
        repo.createAccount(
          const AccountDraft(name: 'TUNAI', type: AccountType.cash),
        ),
        throwsA(isA<AccountNameTakenException>()),
      );
    });

    test('update keeps own name and changes other fields', () async {
      final cash = await accountNamed('Tunai');
      await repo.updateAccount(
        cash.id,
        const AccountDraft(
          name: 'tunai',
          type: AccountType.ewallet,
          initialBalance: 5000,
        ),
      );

      final updated = await accountNamed('tunai');
      expect(updated.type, AccountType.ewallet);
      expect(updated.initialBalance, 5000);
      expect(updated.balance, 5000);
    });

    test('update rejects a name used by another account', () async {
      final bca = await repo.createAccount(
        const AccountDraft(name: 'BCA', type: AccountType.bank),
      );
      await expectLater(
        repo.updateAccount(
          bca,
          const AccountDraft(name: 'Tunai', type: AccountType.bank),
        ),
        throwsA(isA<AccountNameTakenException>()),
      );
    });

    test('update throws for unknown id', () async {
      await expectLater(
        repo.updateAccount(
          'nope',
          const AccountDraft(name: 'X', type: AccountType.bank),
        ),
        throwsA(isA<AccountNotFoundException>()),
      );
    });
  });

  group('delete / restore', () {
    test('refuses to delete the last active account', () async {
      final cash = await accountNamed('Tunai');
      await expectLater(
        repo.deleteAccount(cash.id),
        throwsA(isA<LastAccountException>()),
      );
    });

    test('deletes account with its transactions and restores them', () async {
      final bca = await repo.createAccount(
        const AccountDraft(
          name: 'BCA',
          type: AccountType.bank,
          initialBalance: 100000,
        ),
      );
      final cash = (await accountNamed('Tunai')).id;
      await addTx(TransactionType.expense, 10000, bca);
      await addTx(TransactionType.transfer, 40000, bca, toAccountId: cash);
      // Transaksi yang sudah dihapus sebelumnya tidak boleh ikut dipulihkan.
      final oldTx = await addTx(TransactionType.income, 1, bca);
      await (db.update(db.transactions)..where((t) => t.id.equals(oldTx)))
          .write(TransactionsCompanion(deletedAt: Value(DateTime(2026))));

      expect(await repo.countTransactions(bca), 2);
      expect(await repo.countTransactions(cash), 1);

      final token = await repo.deleteAccount(bca);
      expect((await accounts()).map((a) => a.name), ['Tunai']);
      // Transfer masuk ke Tunai ikut terhapus.
      expect((await accountNamed('Tunai')).balance, 0);
      expect(await repo.countTransactions(cash), 0);

      await repo.restoreAccount(bca, token);
      expect((await accountNamed('BCA')).balance, 50000);
      expect((await accountNamed('Tunai')).balance, 40000);
      expect(await repo.countTransactions(bca), 2);
    });
  });
}
