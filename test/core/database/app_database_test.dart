import 'package:drift/drift.dart' hide isNull, isNotNull;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ledgex/core/database/app_database.dart';
import 'package:ledgex/core/domain/finance_enums.dart';

void main() {
  late AppDatabase db;

  setUp(() => db = AppDatabase(NativeDatabase.memory()));
  tearDown(() => db.close());

  Future<String> insertAccount(String name) async {
    final row = await db
        .into(db.accounts)
        .insertReturning(
          AccountsCompanion.insert(name: name, type: AccountType.bank),
        );
    return row.id;
  }

  Future<String> categoryId(CategoryType type) async {
    final row = await (db.select(
      db.categories,
    )..where((c) => c.type.equalsValue(type))).get();
    return row.first.id;
  }

  Future<String> cashId() async =>
      (await db.select(db.accounts).getSingle()).id;

  group('seed data', () {
    test('creates default categories and a cash account', () async {
      final categories = await db.select(db.categories).get();
      final expense = categories.where((c) => c.type == CategoryType.expense);
      final income = categories.where((c) => c.type == CategoryType.income);

      expect(expense, hasLength(8));
      expect(income, hasLength(5));
      expect(categories.every((c) => c.isDefault), isTrue);
      expect(categories.every((c) => c.deletedAt == null), isTrue);

      final accounts = await db.select(db.accounts).get();
      expect(accounts, hasLength(1));
      expect(accounts.single.name, 'Tunai');
      expect(accounts.single.type, AccountType.cash);
      expect(accounts.single.initialBalance, 0);
    });

    test('generates UUID ids and timestamps', () async {
      final account = await db.select(db.accounts).getSingle();
      expect(
        account.id,
        matches(RegExp(r'^[0-9a-f]{8}-[0-9a-f]{4}-4[0-9a-f]{3}-')),
      );
      expect(account.createdAt, isNotNull);
      expect(account.updatedAt, isNotNull);
    });
  });

  group('transactions constraints', () {
    Future<void> insertTx(TransactionsCompanion tx) =>
        db.into(db.transactions).insert(tx);

    test('accepts a valid expense', () async {
      await insertTx(
        TransactionsCompanion.insert(
          type: TransactionType.expense,
          amount: 25000,
          date: DateTime(2026, 12, 5),
          accountId: await cashId(),
          categoryId: Value(await categoryId(CategoryType.expense)),
        ),
      );
      expect(await db.select(db.transactions).get(), hasLength(1));
    });

    test('accepts a valid transfer', () async {
      await insertTx(
        TransactionsCompanion.insert(
          type: TransactionType.transfer,
          amount: 100000,
          date: DateTime(2026, 12, 5),
          accountId: await cashId(),
          toAccountId: Value(await insertAccount('BCA')),
        ),
      );
      expect(await db.select(db.transactions).get(), hasLength(1));
    });

    test('rejects amount <= 0', () async {
      final tx = TransactionsCompanion.insert(
        type: TransactionType.expense,
        amount: 0,
        date: DateTime(2026, 12, 5),
        accountId: await cashId(),
        categoryId: Value(await categoryId(CategoryType.expense)),
      );
      await expectLater(insertTx(tx), throwsA(isA<SqliteException>()));
    });

    test('rejects income/expense without category', () async {
      final tx = TransactionsCompanion.insert(
        type: TransactionType.income,
        amount: 5000,
        date: DateTime(2026, 12, 5),
        accountId: await cashId(),
      );
      await expectLater(insertTx(tx), throwsA(isA<SqliteException>()));
    });

    test('rejects income/expense with toAccountId', () async {
      final tx = TransactionsCompanion.insert(
        type: TransactionType.expense,
        amount: 5000,
        date: DateTime(2026, 12, 5),
        accountId: await cashId(),
        toAccountId: Value(await insertAccount('BCA')),
        categoryId: Value(await categoryId(CategoryType.expense)),
      );
      await expectLater(insertTx(tx), throwsA(isA<SqliteException>()));
    });

    test('rejects transfer without destination or with category', () async {
      final cash = await cashId();
      final bca = await insertAccount('BCA');

      await expectLater(
        insertTx(
          TransactionsCompanion.insert(
            type: TransactionType.transfer,
            amount: 5000,
            date: DateTime(2026, 12, 5),
            accountId: cash,
          ),
        ),
        throwsA(isA<SqliteException>()),
      );

      await expectLater(
        insertTx(
          TransactionsCompanion.insert(
            type: TransactionType.transfer,
            amount: 5000,
            date: DateTime(2026, 12, 5),
            accountId: cash,
            toAccountId: Value(bca),
            categoryId: Value(await categoryId(CategoryType.expense)),
          ),
        ),
        throwsA(isA<SqliteException>()),
      );
    });

    test('rejects transfer to the same account', () async {
      final cash = await cashId();
      final tx = TransactionsCompanion.insert(
        type: TransactionType.transfer,
        amount: 5000,
        date: DateTime(2026, 12, 5),
        accountId: cash,
        toAccountId: Value(cash),
      );
      await expectLater(insertTx(tx), throwsA(isA<SqliteException>()));
    });

    test('enforces foreign keys', () async {
      final tx = TransactionsCompanion.insert(
        type: TransactionType.expense,
        amount: 5000,
        date: DateTime(2026, 12, 5),
        accountId: 'does-not-exist',
        categoryId: Value(await categoryId(CategoryType.expense)),
      );
      await expectLater(insertTx(tx), throwsA(isA<SqliteException>()));
    });
  });

  test('stores and reads back transaction date at second precision', () async {
    final date = DateTime(2026, 12, 31, 23, 59, 30);
    await db
        .into(db.transactions)
        .insert(
          TransactionsCompanion.insert(
            type: TransactionType.income,
            amount: 1,
            date: date,
            accountId: await cashId(),
            categoryId: Value(await categoryId(CategoryType.income)),
          ),
        );
    final row = await db.select(db.transactions).getSingle();
    expect(row.date, date);
  });
}
