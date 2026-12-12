import 'dart:async';

import 'package:drift/native.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:ledgex/app/app.dart';
import 'package:ledgex/app/router.dart';
import 'package:ledgex/core/database/app_database.dart';
import 'package:ledgex/core/database/database_provider.dart';
import 'package:ledgex/core/widgets/blur_app_bar.dart';
import 'package:ledgex/features/accounts/presentation/widgets/total_balance_card.dart';
import 'package:ledgex/features/categories/presentation/widgets/category_tile.dart';
import 'package:material_ui/material_ui.dart';

import '../../helpers/navigation.dart';

void main() {
  late AppDatabase db;

  setUpAll(() => initializeDateFormatting('id_ID'));
  setUp(() => db = AppDatabase(NativeDatabase.memory()));
  tearDown(() async => db.close());

  /// Konten di [content] belum di-scroll, jadi harus mulai di bawah header,
  /// tidak tertutup olehnya. Header-nya sendiri memakai blur.
  void expectBelowHeader(WidgetTester tester, Finder content, String screen) {
    final header = find.byType(BlurAppBar).last;
    expect(
      find.descendant(of: header, matching: find.byType(BackdropFilter)),
      findsOneWidget,
      reason: screen,
    );
    expect(
      tester.getTopLeft(content.first).dy,
      greaterThanOrEqualTo(tester.getBottomLeft(header).dy),
      reason: screen,
    );
  }

  testWidgets('content starts below the blurred header on every screen', (
    tester,
  ) async {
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

    final previousMonth = find.byTooltip('Bulan sebelumnya');
    expectBelowHeader(tester, previousMonth, 'Beranda');

    await tester.tap(navTab('Akun'));
    await tester.pumpAndSettle();
    expectBelowHeader(tester, find.byType(TotalBalanceCard), 'Akun');

    await tester.tap(navTab('Kategori'));
    await tester.pumpAndSettle();
    expectBelowHeader(tester, find.byType(CategoryTile), 'Kategori');

    await tester.tap(navTab('Beranda'));
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip('Pengaturan'));
    await tester.pumpAndSettle();
    expectBelowHeader(tester, find.text('Tampilan'), 'Pengaturan');

    final router = GoRouter.of(tester.element(find.text('Tampilan')));
    router.pop();
    await tester.pumpAndSettle();
    unawaited(router.push(AppRoutes.recap));
    await tester.pumpAndSettle();
    expectBelowHeader(tester, previousMonth, 'Rekap');

    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump(const Duration(seconds: 1));
  });
}
