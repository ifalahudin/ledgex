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

  Future<void> openCategoriesTab(WidgetTester tester) async {
    // Layar setinggi HP agar seluruh form (termasuk tombol Simpan) terlihat.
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
    await tester.tap(navTab('Kategori'));
    await tester.pumpAndSettle();
  }

  Future<void> tearDownApp(WidgetTester tester) async {
    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump(const Duration(seconds: 1));
  }

  Future<void> tapSave(WidgetTester tester) async {
    await tester.ensureVisible(find.text('Simpan'));
    await tester.tap(find.text('Simpan'));
    await tester.pumpAndSettle();
  }

  testWidgets('switches between expense and income lists', (tester) async {
    await openCategoriesTab(tester);

    expect(find.text('Makan & Minum'), findsOneWidget);
    expect(find.text('Gaji'), findsNothing);

    await tester.tap(find.text('Pemasukan'));
    await tester.pumpAndSettle();
    expect(find.text('Gaji'), findsOneWidget);
    expect(find.text('Makan & Minum'), findsNothing);

    await tearDownApp(tester);
  });

  testWidgets('adds an income category with chosen icon', (tester) async {
    await openCategoriesTab(tester);
    await tester.tap(find.text('Pemasukan'));
    await tester.pumpAndSettle();

    await tester.tap(find.byTooltip('Tambah Kategori'));
    await tester.pumpAndSettle();
    expect(find.text('Tambah Kategori'), findsOneWidget);

    await tester.enterText(
      find.widgetWithText(TextFormField, 'Nama kategori'),
      'Freelance',
    );
    await tester.tap(find.byKey(const ValueKey('icon-work')));
    await tapSave(tester);

    // Kembali ke daftar pemasukan, kategori baru ada di paling bawah.
    expect(find.text('Freelance'), findsOneWidget);

    await tearDownApp(tester);
  });

  testWidgets('shows duplicate name error', (tester) async {
    await openCategoriesTab(tester);
    await tester.tap(find.byTooltip('Tambah Kategori'));
    await tester.pumpAndSettle();

    await tester.enterText(
      find.widgetWithText(TextFormField, 'Nama kategori'),
      'belanja',
    );
    await tapSave(tester);
    expect(find.text('Nama kategori sudah dipakai'), findsOneWidget);

    await tearDownApp(tester);
  });

  testWidgets('edits, deletes, and undoes a category', (tester) async {
    await openCategoriesTab(tester);

    await tester.tap(find.text('Hiburan'));
    await tester.pumpAndSettle();
    expect(find.text('Edit Kategori'), findsOneWidget);
    expect(
      find.text('Jenis kategori tidak bisa diubah setelah dibuat.'),
      findsOneWidget,
    );

    await tester.enterText(
      find.widgetWithText(TextFormField, 'Nama kategori'),
      'Hiburan & Hobi',
    );
    await tapSave(tester);
    expect(find.text('Hiburan & Hobi'), findsOneWidget);

    await tester.tap(find.text('Hiburan & Hobi'));
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip('Hapus kategori'));
    await tester.pumpAndSettle();
    expect(find.text('Hapus "Hiburan & Hobi"?'), findsOneWidget);
    await tester.tap(find.widgetWithText(FilledButton, 'Hapus'));
    await tester.pumpAndSettle();

    expect(find.text('Hiburan & Hobi'), findsNothing);
    await tester.tap(find.text('Urungkan'));
    await tester.pumpAndSettle();
    expect(find.text('Hiburan & Hobi'), findsOneWidget);

    await tearDownApp(tester);
  });
}
