import 'package:drift/native.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ledgex/app/app.dart';
import 'package:ledgex/core/database/app_database.dart';
import 'package:ledgex/core/database/database_provider.dart';
import 'package:ledgex/core/widgets/app_wordmark.dart';
import 'package:ledgex/core/domain/finance_enums.dart';
import 'package:ledgex/core/domain/settings_enums.dart';
import 'package:ledgex/core/utils/month_range.dart';
import 'package:ledgex/features/categories/data/drift_category_repository.dart';
import 'package:ledgex/features/settings/data/drift_settings_repository.dart';
import 'package:ledgex/features/transactions/data/drift_transaction_repository.dart';
import 'package:ledgex/features/transactions/domain/transaction.dart';
import 'package:material_ui/material_ui.dart';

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

  /// Pengeluaran "Makan & Minum": [current] bulan ini, [previous] bulan lalu.
  Future<void> seedExpenses(int current, int previous) async {
    final categories = DriftCategoryRepository(db);
    final tx = DriftTransactionRepository(db);
    final food = (await categories.watchCategories(CategoryType.expense).first)
        .singleWhere((c) => c.name == 'Makan & Minum')
        .id;
    final cash = (await db.select(db.accounts).get()).single.id;
    final month = MonthRange.current();

    Future<void> add(int amount, DateTime date) => tx.createTransaction(
      TransactionDraft(
        type: TransactionType.expense,
        amount: amount,
        date: date,
        accountId: cash,
        categoryId: food,
      ),
    );
    if (current > 0) await add(current, month.start);
    if (previous > 0) await add(previous, month.previous.start);
  }

  testWidgets('Beranda shows recap; recap screen compares months', (
    tester,
  ) async {
    await tester.runAsync(() => seedExpenses(120000, 100000));
    await boot(tester);

    expect(find.text('Rekap Bulanan'), findsOneWidget);
    expect(find.text('Naik Rp20.000 (+20%)'), findsOneWidget);

    await tester.tap(find.text('Lihat rincian'));
    await tester.pumpAndSettle();
    expect(find.text('Rekap Bulanan'), findsOneWidget); // judul AppBar
    // Total + satu kategori, keduanya naik 20%.
    expect(find.text('Naik Rp20.000 (+20%)'), findsNWidgets(2));
    expect(find.text('Makan & Minum'), findsOneWidget);

    await tearDownApp(tester);
  });

  testWidgets('previous month 0 shows "—" instead of a percentage', (
    tester,
  ) async {
    await tester.runAsync(() => seedExpenses(50000, 0));
    await boot(tester);

    expect(find.text('Naik Rp50.000 (—)'), findsOneWidget);

    await tearDownApp(tester);
  });

  testWidgets('defaults to light even when the system is dark', (tester) async {
    tester.platformDispatcher.platformBrightnessTestValue = Brightness.dark;
    addTearDown(tester.platformDispatcher.clearPlatformBrightnessTestValue);
    await boot(tester);
    expect(
      Theme.of(tester.element(find.byType(AppWordmark))).brightness,
      Brightness.light,
    );

    await tester.tap(find.byTooltip('Pengaturan'));
    await tester.pumpAndSettle();
    expect(
      tester.widget<SwitchListTile>(find.byType(SwitchListTile)).value,
      isFalse,
    );
    expect(find.text('Saat ini mengikuti pengaturan sistem'), findsNothing);

    await tearDownApp(tester);
  });

  testWidgets('settings toggles dark mode and saves it', (tester) async {
    await boot(tester);
    expect(
      Theme.of(tester.element(find.byType(AppWordmark))).brightness,
      Brightness.light,
    );

    await tester.tap(find.byTooltip('Pengaturan'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Mode gelap'));
    await tester.pumpAndSettle();
    expect(
      Theme.of(tester.element(find.text('Mode gelap'))).brightness,
      Brightness.dark,
    );
    expect(find.text('Saat ini mengikuti pengaturan sistem'), findsNothing);
    expect(
      (await tester.runAsync(
        () => DriftSettingsRepository(db).readPreferences(),
      ))?.theme,
      ThemePreference.dark,
    );

    await tearDownApp(tester);
  });
}
