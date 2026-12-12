import 'package:drift/native.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ledgex/app/app.dart';
import 'package:ledgex/core/database/app_database.dart';
import 'package:ledgex/core/database/database_provider.dart';
import 'package:ledgex/core/utils/date_formatter.dart';
import 'package:ledgex/core/utils/month_range.dart';
import 'package:ledgex/features/budget/data/drift_budget_repository.dart';
import 'package:ledgex/features/budget/domain/budget.dart';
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

  Future<void> openTab(WidgetTester tester, String label) async {
    await tester.tap(navTab(label));
    await tester.pumpAndSettle();
  }

  Future<void> tapVisible(WidgetTester tester, Finder finder) async {
    await tester.ensureVisible(finder);
    await tester.pumpAndSettle();
    await tester.tap(finder);
    await tester.pumpAndSettle();
  }

  Future<void> addBudget(
    WidgetTester tester, {
    required String amount,
    String? category,
  }) async {
    await tester.tap(find.byTooltip('Tambah Budget'));
    await tester.pumpAndSettle();
    if (category == null) {
      await tester.tap(find.text('Total'));
    } else {
      await tester.tap(find.text('Per kategori'));
      await tester.pumpAndSettle();
      await tapVisible(tester, find.widgetWithText(ChoiceChip, category));
    }
    await tester.pumpAndSettle();
    await tester.enterText(
      find.widgetWithText(TextFormField, 'Batas pengeluaran'),
      amount,
    );
    await tapVisible(tester, find.text('Simpan'));
  }

  Future<void> addExpense(
    WidgetTester tester, {
    required String amount,
    required String category,
  }) async {
    await tester.tap(find.byTooltip('Tambah Transaksi'));
    await tester.pumpAndSettle();
    await tester.enterText(
      find.widgetWithText(TextFormField, 'Nominal'),
      amount,
    );
    await tapVisible(tester, find.widgetWithText(ChoiceChip, category));
    await tapVisible(tester, find.text('Simpan'));
  }

  testWidgets('sets budgets, warns at 80% and when exceeded', (tester) async {
    await boot(tester);
    await openTab(tester, 'Budget');
    expect(find.textContaining('Belum ada budget di'), findsOneWidget);

    await addBudget(tester, amount: '1000000');
    expect(find.text('Budget Total'), findsOneWidget);
    expect(find.text('Terpakai 0% · sisa Rp1.000.000'), findsOneWidget);

    await openTab(tester, 'Transaksi');
    await addExpense(tester, amount: '850000', category: 'Makan & Minum');

    await openTab(tester, 'Budget');
    expect(
      find.text('Hampir habis: terpakai 85% · sisa Rp150.000'),
      findsOneWidget,
    );

    await addBudget(tester, amount: '500000', category: 'Makan & Minum');
    expect(find.text('Melebihi budget Rp350.000'), findsOneWidget);
    expect(
      find.text('Jumlah budget kategori melebihi budget total.'),
      findsNothing,
    );

    // Ringkasan juga muncul di Beranda.
    await openTab(tester, 'Beranda');
    expect(
      find.text('Hampir habis: terpakai 85% · sisa Rp150.000'),
      findsOneWidget,
    );
    expect(find.text('Melebihi budget Rp350.000'), findsOneWidget);

    await tearDownApp(tester);
  });

  testWidgets('edits, deletes and undoes a category budget', (tester) async {
    await boot(tester);
    await openTab(tester, 'Budget');
    await addBudget(tester, amount: '200000', category: 'Transportasi');
    expect(find.text('Budget Rp200.000'), findsOneWidget);

    // Edit nominal
    await tester.tap(find.text('Transportasi'));
    await tester.pumpAndSettle();
    expect(find.text('Edit Budget'), findsOneWidget);
    expect(find.text('200.000'), findsOneWidget);
    await tester.enterText(
      find.widgetWithText(TextFormField, 'Batas pengeluaran'),
      '250000',
    );
    await tapVisible(tester, find.text('Simpan'));
    expect(find.text('Budget Rp250.000'), findsOneWidget);

    // Hapus + undo
    await tester.tap(find.text('Transportasi'));
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip('Hapus budget'));
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(FilledButton, 'Hapus'));
    await tester.pumpAndSettle();
    expect(find.text('Transportasi'), findsNothing);
    expect(find.text('Budget dihapus'), findsOneWidget);

    await tester.tap(find.text('Urungkan'));
    await tester.pumpAndSettle();
    expect(find.text('Transportasi'), findsOneWidget);

    await tearDownApp(tester);
  });

  testWidgets('copies budgets from the previous month', (tester) async {
    final previous = MonthRange.current().previous;
    await tester.runAsync(
      () =>
          DriftBudgetRepository(db)
              .createBudget(BudgetDraft(month: previous, amount: 3000000)),
    );

    await boot(tester);
    await openTab(tester, 'Budget');
    final label = 'Salin dari ${DateFormatter.monthYear(previous.start)}';
    expect(find.text(label), findsOneWidget);

    await tester.tap(find.text(label));
    await tester.pumpAndSettle();
    expect(find.text('1 budget disalin'), findsOneWidget);
    expect(find.text('Budget Total'), findsOneWidget);
    expect(find.text('Terpakai 0% · sisa Rp3.000.000'), findsOneWidget);

    await tearDownApp(tester);
  });
}
