import 'dart:convert';

import 'package:drift/native.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ledgex/app/app.dart';
import 'package:ledgex/core/database/app_database.dart';
import 'package:ledgex/core/database/database_provider.dart';
import 'package:ledgex/features/settings/presentation/backup_providers.dart';
import 'package:material_ui/material_ui.dart';

const header = 'id,tanggal,jam,jenis,nominal,akun,akun_tujuan,kategori,catatan';

void main() {
  late AppDatabase db;
  List<int>? picked;

  setUp(() {
    db = AppDatabase(NativeDatabase.memory());
    picked = null;
  });
  tearDown(() async => db.close());

  Future<void> openSettings(WidgetTester tester) async {
    tester.view.physicalSize = const Size(1080, 2400);
    tester.view.devicePixelRatio = 2.5;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          appDatabaseProvider.overrideWithValue(db),
          pickBackupFileProvider.overrideWithValue(
            ({required dialogTitle}) async => picked,
          ),
        ],
        child: const LedgexApp(),
      ),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip('Pengaturan'));
    await tester.pumpAndSettle();
  }

  Future<void> tapImport(WidgetTester tester) async {
    await tester.tap(find.text('Import CSV (restore)'));
    await tester.pumpAndSettle();
  }

  Future<void> tearDownApp(WidgetTester tester) async {
    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump(const Duration(seconds: 1));
  }

  Future<int> transactionCount(WidgetTester tester) async =>
      (await tester.runAsync(() => db.select(db.transactions).get()))!.length;

  testWidgets('previews, confirms, imports, then skips on re-import', (
    tester,
  ) async {
    picked = utf8.encode(
      '﻿$header\r\n'
      't1,01-12-2026,09:00,expense,15000,Tunai,,Kopi,\r\n'
      't2,02-12-2026,10:30,income,500000,BCA,,Gaji,Desember\r\n',
    );
    await openSettings(tester);

    await tapImport(tester);
    expect(find.text('Import transaksi?'), findsOneWidget);
    expect(find.text('2 transaksi baru akan ditambahkan.'), findsOneWidget);
    expect(find.text('BCA (saldo awal Rp0)'), findsOneWidget); // akun baru
    expect(find.text('Kopi (Pengeluaran)'), findsOneWidget); // kategori baru

    // Batal: tidak ada yang ditulis.
    await tester.tap(find.text('Batal'));
    await tester.pumpAndSettle();
    expect(await transactionCount(tester), 0);

    await tapImport(tester);
    await tester.tap(find.text('Import'));
    await tester.pumpAndSettle();
    expect(find.text('2 transaksi diimport'), findsOneWidget);
    expect(await transactionCount(tester), 2);

    await tapImport(tester);
    expect(find.text('Semua transaksi di file sudah ada'), findsOneWidget);
    expect(await transactionCount(tester), 2);

    await tearDownApp(tester);
  });

  testWidgets('shows the line number of an invalid row', (tester) async {
    picked = utf8.encode(
      '$header\r\n'
      't1,01-12-2026,09:00,expense,15000,Tunai,,Kopi,\r\n'
      't2,2026-12-02,09:00,expense,Rp1.000,Tunai,,Kopi,\r\n',
    );
    await openSettings(tester);

    await tapImport(tester);
    expect(find.text('File tidak bisa diimport'), findsOneWidget);
    expect(
      find.text('Baris 3: tanggal "2026-12-02" harus berformat dd-MM-yyyy'),
      findsOneWidget,
    );
    await tester.tap(find.text('OK'));
    await tester.pumpAndSettle();
    expect(await transactionCount(tester), 0);

    await tearDownApp(tester);
  });

  testWidgets('does nothing when the picker is cancelled', (tester) async {
    await openSettings(tester);

    await tapImport(tester);
    expect(find.byType(AlertDialog), findsNothing);
    expect(find.byType(SnackBar), findsNothing);

    await tearDownApp(tester);
  });
}
