import 'package:drift/native.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ledgex/app/app.dart';
import 'package:ledgex/core/database/app_database.dart';
import 'package:ledgex/core/database/database_provider.dart';
import 'package:material_ui/material_ui.dart';

import '../../../helpers/navigation.dart';

void main() {
  late AppDatabase db;

  setUp(() => db = AppDatabase(NativeDatabase.memory()));
  // Ditutup di luar fake-async zone milik testWidgets.
  tearDown(() => db.close());

  Future<void> boot(WidgetTester tester) async {
    tester.view.physicalSize = const Size(1080, 2400);
    tester.view.devicePixelRatio = 2.5;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(
      ProviderScope(
        overrides: [appDatabaseProvider.overrideWithValue(db)],
        child: const LedgexApp(),
      ),
    );
    await tester.pumpAndSettle();
  }

  Future<void> tearDownApp(WidgetTester tester) async {
    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump(const Duration(seconds: 1));
  }

  Future<void> tapVisible(WidgetTester tester, Finder finder) async {
    await tester.ensureVisible(finder);
    await tester.pumpAndSettle();
    await tester.tap(finder);
    await tester.pumpAndSettle();
  }

  Future<void> addTransaction(
    WidgetTester tester, {
    required String amount,
    String? type,
    String? category,
  }) async {
    await tester.tap(find.byTooltip('Tambah Transaksi'));
    await tester.pumpAndSettle();
    if (type != null) {
      await tester.tap(find.text(type));
      await tester.pumpAndSettle();
    }
    await tester.enterText(
      find.widgetWithText(TextFormField, 'Nominal'),
      amount,
    );
    if (category != null) {
      await tapVisible(tester, find.widgetWithText(ChoiceChip, category));
    }
    await tapVisible(tester, find.text('Simpan'));
  }

  Future<void> openTab(WidgetTester tester, String label) async {
    await tester.tap(navTab(label));
    await tester.pumpAndSettle();
  }

  testWidgets('Beranda has no add button; other tabs do', (tester) async {
    await boot(tester);
    expect(find.byType(FloatingActionButton), findsNothing);

    await openTab(tester, 'Transaksi');
    expect(find.byTooltip('Tambah Transaksi'), findsOneWidget);

    await tearDownApp(tester);
  });

  testWidgets('adds transactions and Beranda charts follow', (tester) async {
    await boot(tester);
    await openTab(tester, 'Transaksi');
    await addTransaction(tester, amount: '25000', category: 'Makan & Minum');

    await openTab(tester, 'Beranda');
    expect(find.text('Selisih Bulan Ini'), findsOneWidget);
    expect(find.text('Makan & Minum  100%'), findsOneWidget);
    expect(
      find.text(
        'Belum ada pemasukan bulan ini, semua pengeluaran jadi defisit.',
      ),
      findsOneWidget,
    );
    // Selisih di cincin + nominal di daftar transaksi terakhir.
    expect(find.text('-Rp25.000'), findsNWidgets(2));

    await openTab(tester, 'Transaksi');
    await addTransaction(
      tester,
      amount: '100000',
      type: 'Pemasukan',
      category: 'Gaji',
    );
    await openTab(tester, 'Beranda');
    expect(find.text('25% pemasukan sudah terpakai.'), findsOneWidget);
    expect(find.text('+Rp75.000'), findsOneWidget);
    expect(find.text('Gaji  100%'), findsOneWidget);

    await tearDownApp(tester);
  });

  testWidgets('validates amount and category', (tester) async {
    await boot(tester);
    await openTab(tester, 'Transaksi');
    await tester.tap(find.byTooltip('Tambah Transaksi'));
    await tester.pumpAndSettle();

    await tapVisible(tester, find.text('Simpan'));
    expect(find.text('Nominal wajib diisi'), findsOneWidget);
    expect(find.text('Pilih kategori dulu'), findsOneWidget);

    await tearDownApp(tester);
  });

  testWidgets('transfer needs at least two accounts', (tester) async {
    await boot(tester);
    await openTab(tester, 'Transaksi');
    await tester.tap(find.byTooltip('Tambah Transaksi'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Transfer'));
    await tester.pumpAndSettle();

    expect(
      find.text('Tambahkan minimal 2 akun untuk mencatat transfer.'),
      findsOneWidget,
    );
    expect(find.text('Kategori'), findsNothing);

    await tearDownApp(tester);
  });

  testWidgets('lists, edits, deletes and undoes in Transaksi tab', (
    tester,
  ) async {
    await boot(tester);
    await tester.tap(navTab('Transaksi'));
    await tester.pumpAndSettle();
    expect(find.text('Belum ada transaksi di bulan ini'), findsOneWidget);

    await addTransaction(tester, amount: '15000', category: 'Transportasi');
    expect(find.text('Transportasi'), findsOneWidget);
    expect(find.text('-Rp15.000'), findsNWidgets(2)); // tile + net harian

    // Edit
    await tester.tap(find.text('Transportasi'));
    await tester.pumpAndSettle();
    expect(find.text('Edit Transaksi'), findsOneWidget);
    expect(find.text('15.000'), findsOneWidget);
    await tester.enterText(
      find.widgetWithText(TextFormField, 'Nominal'),
      '18000',
    );
    await tapVisible(tester, find.text('Simpan'));
    expect(find.text('-Rp18.000'), findsNWidgets(2));

    // Hapus + undo
    await tester.tap(find.text('Transportasi'));
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip('Hapus transaksi'));
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(FilledButton, 'Hapus'));
    await tester.pumpAndSettle();
    expect(find.text('Transportasi'), findsNothing);
    expect(find.text('Transaksi dihapus'), findsOneWidget);

    await tester.tap(find.text('Urungkan'));
    await tester.pumpAndSettle();
    expect(find.text('Transportasi'), findsOneWidget);

    await tearDownApp(tester);
  });
}
