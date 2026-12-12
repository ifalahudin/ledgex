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
  // Ditutup di luar fake-async zone milik testWidgets; menutup di dalam
  // body test akan menggantung.
  tearDown(() => db.close());

  Future<void> openAccountsTab(WidgetTester tester) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [appDatabaseProvider.overrideWithValue(db)],
        child: const LedgexApp(),
      ),
    );
    await tester.pumpAndSettle();
    await tester.tap(navTab('Akun'));
    await tester.pumpAndSettle();
  }

  /// Membongkar widget agar stream query drift ditutup dan tidak ada timer
  /// yang tersisa di akhir test.
  Future<void> tearDownApp(WidgetTester tester) async {
    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump(const Duration(seconds: 1));
  }

  Future<void> fillAndSave(
    WidgetTester tester, {
    required String name,
    String? type,
    String? balance,
  }) async {
    await tester.enterText(
      find.widgetWithText(TextFormField, 'Nama akun'),
      name,
    );
    if (type != null) await tester.tap(find.widgetWithText(ChoiceChip, type));
    if (balance != null) {
      await tester.enterText(
        find.widgetWithText(TextFormField, 'Saldo awal'),
        balance,
      );
    }
    await tester.tap(find.text('Simpan'));
    await tester.pumpAndSettle();
  }

  testWidgets('shows seeded cash account and total balance', (tester) async {
    await openAccountsTab(tester);

    expect(find.text('Total Saldo'), findsOneWidget);
    expect(find.text('Tunai'), findsWidgets);
    expect(find.text('Rp0'), findsNWidgets(2));
    expect(find.text('1 akun'), findsOneWidget);

    await tearDownApp(tester);
  });

  testWidgets('adds a new account with formatted balance', (tester) async {
    await openAccountsTab(tester);

    await tester.tap(find.byTooltip('Tambah Akun'));
    await tester.pumpAndSettle();
    expect(find.text('Tambah Akun'), findsOneWidget);

    await fillAndSave(tester, name: 'BCA', type: 'Bank', balance: '1500000');

    expect(find.text('BCA'), findsOneWidget);
    expect(find.text('Rp1.500.000'), findsNWidgets(2));
    expect(find.text('2 akun'), findsOneWidget);

    await tearDownApp(tester);
  });

  testWidgets('shows error for empty and duplicate names', (tester) async {
    await openAccountsTab(tester);
    await tester.tap(find.byTooltip('Tambah Akun'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Simpan'));
    await tester.pumpAndSettle();
    expect(find.text('Nama akun wajib diisi'), findsOneWidget);

    await fillAndSave(tester, name: 'tunai');
    expect(find.text('Nama akun sudah dipakai'), findsOneWidget);

    await tearDownApp(tester);
  });

  testWidgets('edits and deletes an account with undo', (tester) async {
    await openAccountsTab(tester);
    await tester.tap(find.byTooltip('Tambah Akun'));
    await tester.pumpAndSettle();
    await fillAndSave(tester, name: 'GoPay', type: 'E-Wallet');

    // Edit
    await tester.tap(find.text('GoPay'));
    await tester.pumpAndSettle();
    expect(find.text('Edit Akun'), findsOneWidget);
    await fillAndSave(tester, name: 'GoPay Utama', balance: '20000');
    expect(find.text('GoPay Utama'), findsOneWidget);
    expect(find.text('Rp20.000'), findsNWidgets(2));

    // Hapus
    await tester.tap(find.text('GoPay Utama'));
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip('Hapus akun'));
    await tester.pumpAndSettle();
    expect(find.text('Hapus "GoPay Utama"?'), findsOneWidget);
    await tester.tap(find.widgetWithText(FilledButton, 'Hapus'));
    await tester.pumpAndSettle();

    expect(find.text('GoPay Utama'), findsNothing);
    expect(find.text('Akun "GoPay Utama" dihapus'), findsOneWidget);

    // Masih tampil sebelum 5 detik
    await tester.pump(const Duration(seconds: 3));
    expect(find.text('Urungkan'), findsOneWidget);

    // Undo
    await tester.tap(find.text('Urungkan'));
    await tester.pumpAndSettle();
    expect(find.text('GoPay Utama'), findsOneWidget);

    await tearDownApp(tester);
  });

  testWidgets('undo snackbar hides by itself after 5 seconds', (tester) async {
    await openAccountsTab(tester);
    await tester.tap(find.byTooltip('Tambah Akun'));
    await tester.pumpAndSettle();
    await fillAndSave(tester, name: 'OVO');

    await tester.tap(find.text('OVO'));
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip('Hapus akun'));
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(FilledButton, 'Hapus'));
    await tester.pumpAndSettle();
    expect(find.text('Urungkan'), findsOneWidget);

    await tester.pump(const Duration(seconds: 5));
    await tester.pumpAndSettle();
    expect(find.text('Urungkan'), findsNothing);
    expect(find.text('OVO'), findsNothing);

    await tearDownApp(tester);
  });
}
