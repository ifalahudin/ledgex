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

CsvBackup backupOf(
  List<TransactionCsvRow> rows, {
  List<AccountCsvRow> accounts = const [],
}) => CsvBackup(accounts: accounts, transactions: rows);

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

    final preview = await importer.preview(backupOf(rows));
    expect(preview.newCount, 1);
    expect(preview.newAccounts, isEmpty);
    expect(preview.newCategories, isEmpty);
    // Pratinjau tidak menulis apa pun.
    expect(await db.select(db.transactions).get(), isEmpty);

    await importer.apply(backupOf(rows));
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

    final preview = await importer.preview(backupOf(rows));
    expect(preview.newAccounts, [
      (name: 'BCA', type: AccountType.other, initialBalance: 0),
      (name: 'GoPay', type: AccountType.other, initialBalance: 0),
    ]);
    expect(preview.newCategories, [
      (name: 'Kopi', type: CategoryType.expense),
      (name: 'Kopi', type: CategoryType.income),
    ]);

    final done = await importer.apply(backupOf(rows));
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
    await importer.apply(backupOf([expense('t1', 1000)]));
    final repo = DriftTransactionRepository(db);
    await importer.apply(backupOf([expense('gone', 5000)]));
    await repo.deleteTransaction('gone');

    final rows = [
      expense('t1', 1000),
      expense('gone', 5000),
      expense('t2', 2000),
      expense('t2', 2000),
    ];
    final preview = await importer.preview(backupOf(rows));
    expect(preview.total, 4);
    expect(preview.newCount, 1);
    expect(preview.duplicateCount, 3);

    await importer.apply(backupOf(rows));
    // Import file yang sama lagi tidak menambah apa-apa.
    expect((await importer.apply(backupOf(rows))).newCount, 0);
    expect(await balances(), {'Tunai': -3000});
  });

  test('does not reuse a deleted category; creates a new one', () async {
    final food = await (db.select(
      db.categories,
    )..where((c) => c.name.equals('Hiburan'))).getSingle();
    await (db.update(db.categories)..where((c) => c.id.equals(food.id))).write(
      CategoriesCompanion(deletedAt: Value(DateTime.now())),
    );

    final preview = await importer.preview(
      backupOf([expense('t1', 1000, category: 'Hiburan')]),
    );
    expect(preview.newCategories, [
      (name: 'Hiburan', type: CategoryType.expense),
    ]);
  });

  test('creates accounts from initial balance rows (v2)', () async {
    final backup = backupOf(
      [expense('t1', 1000, account: 'Kartu Kredit')],
      accounts: const [
        AccountCsvRow(
          id: 'x1',
          name: 'Kartu Kredit',
          type: AccountType.bank,
          initialBalance: -2000000,
        ),
        // Tidak dipakai transaksi mana pun, tetap dibuat.
        AccountCsvRow(
          id: 'x2',
          name: 'Tabungan',
          type: AccountType.other,
          initialBalance: 750000,
        ),
        // Sudah ada: saldo awal yang ada tidak diubah.
        AccountCsvRow(
          id: 'x3',
          name: 'TUNAI',
          type: AccountType.cash,
          initialBalance: 999,
        ),
      ],
    );

    final preview = await importer.preview(backup);
    expect(preview.accountRows, 3);
    expect(preview.newAccounts, [
      (name: 'Kartu Kredit', type: AccountType.bank, initialBalance: -2000000),
      (name: 'Tabungan', type: AccountType.other, initialBalance: 750000),
    ]);

    await importer.apply(backup);
    expect(await balances(), {
      'Tunai': 0,
      'Kartu Kredit': -2001000,
      'Tabungan': 750000,
    });
  });

  test('a file with only new accounts still counts as a change', () async {
    final preview = await importer.preview(
      backupOf(
        const [],
        accounts: const [
          AccountCsvRow(
            id: 'x',
            name: 'GoPay',
            type: AccountType.ewallet,
            initialBalance: 0,
          ),
        ],
      ),
    );
    expect(preview.isEmpty, isFalse);
    expect(preview.hasChanges, isTrue);
  });

  test('export -> import into an empty database restores everything', () async {
    final source = AppDatabase(NativeDatabase.memory());
    addTearDown(source.close);
    await CsvImportService(source).apply(
      backupOf(
        [
          expense('a', 15000, date: DateTime(2026, 11, 30, 20, 5)),
          expense('b', 27500, account: 'BCA', category: 'Kopi'),
        ],
        accounts: const [
          AccountCsvRow(
            id: 'bca',
            name: 'BCA',
            type: AccountType.bank,
            initialBalance: 1000000,
          ),
        ],
      ),
    );

    final csv = TransactionCsv.encode(
      accounts: await DriftAccountRepository(source).watchAccounts().first,
      transactions: await DriftTransactionRepository(source).allTransactions(),
    );
    await importer.apply(TransactionCsv.decode(csv));

    final restored = await DriftTransactionRepository(db).allTransactions();
    expect(restored.map((t) => (t.id, t.amount, t.accountName)), [
      ('a', 15000, 'Tunai'),
      ('b', 27500, 'BCA'),
    ]);
    expect(restored.first.date, DateTime(2026, 11, 30, 20, 5));
    expect(restored.last.categoryName, 'Kopi');
    // Saldo awal & jenis akun ikut kembali, jadi saldonya sama persis.
    expect(await balances(), {'Tunai': -15000, 'BCA': 1000000 - 27500});
    final bca = await (db.select(
      db.accounts,
    )..where((a) => a.name.equals('BCA'))).getSingle();
    expect(bca.type, AccountType.bank);
  });
}
