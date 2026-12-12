import 'package:drift/drift.dart' hide isNull;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:ledgex/core/database/app_database.dart';
import 'package:ledgex/core/domain/finance_enums.dart';
import 'package:ledgex/features/accounts/data/drift_account_repository.dart';
import 'package:ledgex/features/settings/data/csv_import_service.dart';
import 'package:ledgex/features/settings/domain/transaction_csv.dart';
import 'package:ledgex/features/transactions/data/drift_transaction_repository.dart';

TransactionCsvRow expense(
  String id,
  int amount, {
  String account = 'Tunai',
  String category = 'Makan & Minum',
  DateTime? date,
}) => TransactionCsvRow(
  id: id,
  date: date ?? DateTime(2026, 12, 1, 9),
  type: TransactionType.expense,
  amount: amount,
  accountName: account,
  categoryName: category,
);

void main() {
  late AppDatabase db;
  late CsvImportService importer;

  setUpAll(() => initializeDateFormatting('id_ID'));
  setUp(() {
    db = AppDatabase(NativeDatabase.memory());
    importer = CsvImportService(db);
  });
  tearDown(() => db.close());

  Future<Map<String, int>> balances() async => {
    for (final a in await DriftAccountRepository(db).watchAccounts().first)
      a.name: a.balance,
  };

  test('matches existing accounts & categories ignoring case', () async {
    final rows = [
      expense('t1', 15000, account: ' tunai ', category: 'MAKAN & minum'),
    ];

    final preview = await importer.preview(rows);
    expect(preview.newCount, 1);
    expect(preview.newAccounts, isEmpty);
    expect(preview.newCategories, isEmpty);
    // Pratinjau tidak menulis apa pun.
    expect(await db.select(db.transactions).get(), isEmpty);

    await importer.apply(rows);
    final saved = await db.select(db.transactions).getSingle();
    expect(saved.id, 't1');
    expect(saved.amount, 15000);
    expect(saved.date, DateTime(2026, 12, 1, 9));
    expect(await balances(), {'Tunai': -15000});
  });

  test('creates missing accounts and categories once', () async {
    final rows = [
      expense('t1', 1000, account: 'BCA', category: 'Kopi'),
      expense('t2', 2000, account: 'bca', category: 'kopi'),
      TransactionCsvRow(
        id: 't3',
        date: DateTime(2026, 12, 2),
        type: TransactionType.income,
        amount: 9000,
        accountName: 'BCA',
        categoryName: 'Kopi', // nama sama, jenis berbeda
      ),
      TransactionCsvRow(
        id: 't4',
        date: DateTime(2026, 12, 3),
        type: TransactionType.transfer,
        amount: 500,
        accountName: 'BCA',
        toAccountName: 'GoPay',
      ),
    ];

    final preview = await importer.preview(rows);
    expect(preview.newAccounts, ['BCA', 'GoPay']);
    expect(preview.newCategories, [
      (name: 'Kopi', type: CategoryType.expense),
      (name: 'Kopi', type: CategoryType.income),
    ]);

    final done = await importer.apply(rows);
    expect(done.newCount, 4);

    final accounts = await (db.select(
      db.accounts,
    )..where((a) => a.name.isIn(['BCA', 'GoPay']))).get();
    expect(accounts.map((a) => a.type).toSet(), {AccountType.other});
    expect(await balances(), {
      'Tunai': 0,
      'BCA': -1000 - 2000 + 9000 - 500,
      'GoPay': 500,
    });

    final kopi = await (db.select(
      db.categories,
    )..where((c) => c.name.equals('Kopi'))).get();
    expect(kopi, hasLength(2));
    expect(kopi.map((c) => c.icon).toSet(), {CsvImportService.newCategoryIcon});
    // Ditaruh paling bawah di jenisnya.
    final lastExpense =
        await (db.select(db.categories)
              ..where((c) => c.type.equalsValue(CategoryType.expense))
              ..orderBy([(c) => OrderingTerm.desc(c.sortOrder)])
              ..limit(1))
            .getSingle();
    expect(lastExpense.name, 'Kopi');
  });

  test('skips existing ids, deleted ones, and repeats in the file', () async {
    await importer.apply([expense('t1', 1000)]);
    final repo = DriftTransactionRepository(db);
    await importer.apply([expense('gone', 5000)]);
    await repo.deleteTransaction('gone');

    final rows = [
      expense('t1', 1000),
      expense('gone', 5000),
      expense('t2', 2000),
      expense('t2', 2000),
    ];
    final preview = await importer.preview(rows);
    expect(preview.total, 4);
    expect(preview.newCount, 1);
    expect(preview.duplicateCount, 3);

    await importer.apply(rows);
    // Import file yang sama lagi tidak menambah apa-apa.
    expect((await importer.apply(rows)).newCount, 0);
    expect(await balances(), {'Tunai': -3000});
  });

  test('does not reuse a deleted category; creates a new one', () async {
    final food = await (db.select(
      db.categories,
    )..where((c) => c.name.equals('Hiburan'))).getSingle();
    await (db.update(db.categories)..where((c) => c.id.equals(food.id))).write(
      CategoriesCompanion(deletedAt: Value(DateTime.now())),
    );

    final preview = await importer.preview([
      expense('t1', 1000, category: 'Hiburan'),
    ]);
    expect(preview.newCategories, [
      (name: 'Hiburan', type: CategoryType.expense),
    ]);
  });

  test('export -> import into an empty database restores everything', () async {
    final source = AppDatabase(NativeDatabase.memory());
    addTearDown(source.close);
    final sourceImporter = CsvImportService(source);
    await sourceImporter.apply([
      expense('a', 15000, date: DateTime(2026, 11, 30, 20, 5)),
      expense('b', 27500, account: 'BCA', category: 'Kopi'),
    ]);

    final csv = TransactionCsv.encode(
      await DriftTransactionRepository(source).allTransactions(),
    );
    await importer.apply(TransactionCsv.decode(csv));

    final restored = await DriftTransactionRepository(db).allTransactions();
    expect(restored.map((t) => (t.id, t.amount, t.accountName)), [
      ('a', 15000, 'Tunai'),
      ('b', 27500, 'BCA'),
    ]);
    expect(restored.first.date, DateTime(2026, 11, 30, 20, 5));
    expect(restored.last.categoryName, 'Kopi');
  });
}
