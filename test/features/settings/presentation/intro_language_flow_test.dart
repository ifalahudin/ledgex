import 'package:drift/native.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:ledgex/app/app.dart';
import 'package:ledgex/app/app_shell.dart';
import 'package:ledgex/core/database/app_database.dart';
import 'package:ledgex/core/database/database_provider.dart';
import 'package:ledgex/core/domain/settings_enums.dart';
import 'package:ledgex/features/settings/data/drift_settings_repository.dart';
import 'package:ledgex/features/settings/domain/app_preferences.dart';
import 'package:ledgex/features/settings/presentation/settings_providers.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  late AppDatabase db;

  setUpAll(initializeDateFormatting);
  setUp(() => db = AppDatabase(NativeDatabase.memory()));
  tearDown(() async => db.close());

  /// Seperti `main.dart`: pengaturan dibaca dari database sebelum start.
  Future<void> boot(
    WidgetTester tester, {
    Size size = const Size(412, 915),
  }) async {
    tester.view.physicalSize = size;
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final preferences = await tester.runAsync(
      () => DriftSettingsRepository(db).readPreferences(),
    );

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          appDatabaseProvider.overrideWithValue(db),
          initialPreferencesProvider.overrideWithValue(
            preferences ?? const AppPreferences(),
          ),
        ],
        child: const LedgexApp(),
      ),
    );
    await tester.pumpAndSettle();
  }

  Future<void> tearDownApp(WidgetTester tester) async {
    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump(const Duration(seconds: 1));
  }

  Future<AppPreferences?> stored(WidgetTester tester) =>
      tester.runAsync(() => DriftSettingsRepository(db).readPreferences());

  group('intro', () {
    testWidgets('shows once on first launch; skip goes to Beranda', (
      tester,
    ) async {
      await boot(tester);
      expect(find.text('Selamat datang di Ledgex'), findsOneWidget);
      expect(find.byType(NavigationBar), findsNothing);

      await tester.tap(find.text('Lewati'));
      await tester.pumpAndSettle();
      expect(find.byType(NavigationBar), findsOneWidget);
      expect((await stored(tester))?.onboardingCompleted, isTrue);
      await tearDownApp(tester);

      // Dibuka lagi: langsung ke Beranda.
      await boot(tester);
      expect(find.text('Selamat datang di Ledgex'), findsNothing);
      expect(find.byType(NavigationBar), findsOneWidget);
      await tearDownApp(tester);
    });

    testWidgets('picking English on the first page switches the whole app', (
      tester,
    ) async {
      await boot(tester);

      await tester.tap(find.text('English'));
      await tester.pumpAndSettle();
      expect(find.text('Welcome to Ledgex'), findsOneWidget);

      for (final title in [
        'Record every transaction',
        'Set budgets & see recaps',
        'Your data stays on your device',
      ]) {
        await tester.tap(find.text('Next'));
        await tester.pumpAndSettle();
        expect(find.text(title), findsOneWidget);
      }
      // Halaman terakhir: tombol lewati disembunyikan (tidak bisa ditekan).
      expect(find.text('Skip').hitTestable(), findsNothing);

      await tester.tap(find.text('Get started'));
      await tester.pumpAndSettle();
      expect(find.text('Net This Month'), findsOneWidget);
      expect(find.byTooltip('Settings'), findsOneWidget);

      final prefs = await stored(tester);
      expect(prefs?.language, AppLanguage.en);
      expect(prefs?.onboardingCompleted, isTrue);
      await tearDownApp(tester);
    });
  });

  testWidgets('settings switches the language and back', (tester) async {
    await tester.runAsync(
      () => DriftSettingsRepository(db).completeOnboarding(),
    );
    await boot(tester);
    await tester.tap(find.byTooltip('Pengaturan'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('English'));
    await tester.pumpAndSettle();
    expect(find.text('Settings'), findsOneWidget);
    expect(find.text('Dark mode'), findsOneWidget);
    expect(find.text('Export CSV (backup)'), findsOneWidget);

    await tester.tap(find.text('Indonesia'));
    await tester.pumpAndSettle();
    expect(find.text('Pengaturan'), findsOneWidget);
    expect((await stored(tester))?.language, AppLanguage.id);
    await tearDownApp(tester);
  });

  group('nav bar width', () {
    Future<double> barWidth(WidgetTester tester, Size size) async {
      await tester.runAsync(
        () => DriftSettingsRepository(db).completeOnboarding(),
      );
      await boot(tester, size: size);
      final width = tester.getSize(find.byType(NavigationBar)).width;
      await tearDownApp(tester);
      return width;
    }

    testWidgets('stays fixed when the window is wide', (tester) async {
      expect(await barWidth(tester, const Size(1600, 1000)), AppShell.barWidth);
    });

    testWidgets('same width on a phone', (tester) async {
      expect(await barWidth(tester, const Size(412, 915)), AppShell.barWidth);
    });

    testWidgets('shrinks on a narrow screen instead of overflowing', (
      tester,
    ) async {
      // 360 - margin 48 kiri-kanan.
      expect(await barWidth(tester, const Size(360, 780)), 264);
    });
  });
}
