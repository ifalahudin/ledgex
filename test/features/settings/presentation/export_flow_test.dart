import 'dart:convert';
import 'dart:io';

import 'package:drift/native.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ledgex/app/app.dart';
import 'package:ledgex/core/database/app_database.dart';
import 'package:ledgex/core/database/database_provider.dart';
import 'package:ledgex/core/domain/finance_enums.dart';
import 'package:ledgex/features/categories/data/drift_category_repository.dart';
import 'package:ledgex/features/settings/data/csv_backup_service.dart';
import 'package:ledgex/features/settings/domain/transaction_csv.dart';
import 'package:ledgex/features/settings/presentation/backup_providers.dart';
import 'package:ledgex/features/transactions/data/drift_transaction_repository.dart';
import 'package:ledgex/features/transactions/domain/transaction.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  late AppDatabase db;
  late Directory dir;
  late List<CsvBackupFile> shared;

  setUp(() {
    db = AppDatabase(NativeDatabase.memory());
    dir = Directory.systemTemp.createTempSync('ledgex_export_');
    shared = [];
  });
  // Ditutup di luar fake-async zone milik testWidgets.
  tearDown(() async {
    await db.close();
    dir.deleteSync(recursive: true);
  });

  Future<void> openSettings(WidgetTester tester) async {
    tester.view.physicalSize = const Size(1080, 2400);
    tester.view.devicePixelRatio = 2.5;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          appDatabaseProvider.overrideWithValue(db),
          backupDirectoryProvider.overrideWithValue(() async => dir),
          shareBackupFileProvider.overrideWithValue((
            file, {
            required subject,
          }) async {
            shared.add(file);
          }),
        ],
        child: const LedgexApp(),
      ),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip('Pengaturan'));
    await tester.pumpAndSettle();
  }

  Future<void> tearDownApp(WidgetTester tester) async {
    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump(const Duration(seconds: 1));
  }

  testWidgets('exports all transactions to a CSV and shares it', (
    tester,
  ) async {
    await tester.runAsync(() async {
      final food = (await DriftCategoryRepository(
        db,
      ).watchCategories(CategoryType.expense).first).first;
      final cash = (await db.select(db.accounts).get()).single.id;
      final tx = DriftTransactionRepository(db);
      for (final amount in [15000, 27500]) {
        await tx.createTransaction(
          TransactionDraft(
            type: TransactionType.expense,
            amount: amount,
            date: DateTime(2026, 12, 1, 9),
            accountId: cash,
            categoryId: food.id,
          ),
        );
      }
    });
    await openSettings(tester);

    await tester.tap(find.text('Export CSV (backup)'));
    await tester.pumpAndSettle();

    expect(find.text('2 transaksi diexport'), findsOneWidget);
    final file = shared.single;
    expect(file.count, 2);
    expect(
      file.fileName,
      matches(RegExp(r'^ledgex-backup-\d\d-\d\d-\d{4}\.csv$')),
    );

    final bytes = File(file.path).readAsBytesSync();
    expect(bytes.take(3), [0xEF, 0xBB, 0xBF]); // UTF-8 BOM
    final backup = TransactionCsv.decode(utf8.decode(bytes));
    expect(backup.transactions.map((r) => r.amount), [15000, 27500]);
    expect(backup.transactions.first.accountName, 'Tunai');
    // v2: saldo awal setiap akun ikut tersimpan.
    expect(backup.accounts.map((a) => (a.name, a.initialBalance)), [
      ('Tunai', 0),
    ]);

    await tearDownApp(tester);
  });

  testWidgets('tells the user when there is nothing to export', (tester) async {
    await openSettings(tester);

    await tester.tap(find.text('Export CSV (backup)'));
    await tester.pumpAndSettle();

    expect(find.text('Belum ada transaksi untuk diexport'), findsOneWidget);
    expect(shared, isEmpty);

    await tearDownApp(tester);
  });
}
