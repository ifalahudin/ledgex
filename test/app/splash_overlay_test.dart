import 'package:drift/native.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:ledgex/app/app.dart';
import 'package:ledgex/app/splash_overlay.dart';
import 'package:ledgex/core/database/app_database.dart';
import 'package:ledgex/core/database/database_provider.dart';
import 'package:ledgex/core/widgets/brand_logo.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  late AppDatabase db;

  setUpAll(() => initializeDateFormatting('id_ID'));
  setUp(() => db = AppDatabase(NativeDatabase.memory()));
  tearDown(() async => db.close());

  Future<void> launch(WidgetTester tester, {bool reduceMotion = false}) async {
    tester.view.physicalSize = const Size(1080, 2400);
    tester.view.devicePixelRatio = 2.5;
    addTearDown(tester.view.reset);
    if (reduceMotion) {
      tester.platformDispatcher.accessibilityFeaturesTestValue =
          const FakeAccessibilityFeatures(disableAnimations: true);
      addTearDown(
        tester.platformDispatcher.clearAccessibilityFeaturesTestValue,
      );
    }
    await tester.pumpWidget(
      ProviderScope(
        overrides: [appDatabaseProvider.overrideWithValue(db)],
        child: const LedgexApp(showSplash: true),
      ),
    );
  }

  Future<void> tearDownApp(WidgetTester tester) async {
    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump(const Duration(seconds: 1));
  }

  testWidgets('shows the logo over the app, then gets out of the way', (
    tester,
  ) async {
    await launch(tester);
    await tester.pump(const Duration(seconds: 2));
    expect(find.byType(BrandLogo), findsOneWidget);
    // Aplikasi sudah ada di belakangnya, tapi belum bisa disentuh.
    expect(find.byType(NavigationBar), findsOneWidget);
    expect(find.byType(NavigationBar).hitTestable(), findsNothing);

    await tester.pump(SplashOverlay.duration);
    await tester.pumpAndSettle();
    expect(find.byType(BrandLogo), findsNothing);
    expect(find.byType(SplashOverlay), findsOneWidget); // hanya pembungkus
    expect(find.byType(NavigationBar).hitTestable(), findsOneWidget);
    await tearDownApp(tester);
  });

  testWidgets('with reduced motion it still runs its full length', (
    tester,
  ) async {
    await launch(tester, reduceMotion: true);
    await tester.pump(const Duration(milliseconds: 100));
    expect(find.byType(BrandLogo), findsOneWidget);

    await tester.pump(SplashOverlay.duration);
    await tester.pump();
    expect(find.byType(BrandLogo), findsNothing);
    await tearDownApp(tester);
  });

  testWidgets('off by default (as in the other widget tests)', (tester) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [appDatabaseProvider.overrideWithValue(db)],
        child: const LedgexApp(),
      ),
    );
    await tester.pump();
    expect(find.byType(SplashOverlay), findsNothing);
    await tearDownApp(tester);
  });
}
