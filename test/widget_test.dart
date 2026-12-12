import 'package:drift/native.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ledgex/app/app.dart';
import 'package:ledgex/core/database/app_database.dart';
import 'package:ledgex/core/database/database_provider.dart';
import 'package:ledgex/core/widgets/app_wordmark.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  late AppDatabase db;

  setUp(() => db = AppDatabase(NativeDatabase.memory()));
  tearDown(() => db.close());

  testWidgets('App boots to an empty home screen', (tester) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [appDatabaseProvider.overrideWithValue(db)],
        child: const LedgexApp(),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.byType(AppWordmark), findsOneWidget);
    expect(find.text('Selisih Bulan Ini'), findsOneWidget);
    expect(
      find.text('Belum ada pemasukan atau pengeluaran bulan ini.'),
      findsOneWidget,
    );

    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump(const Duration(seconds: 1));
  });
}
