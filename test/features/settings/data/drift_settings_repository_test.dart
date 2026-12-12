import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ledgex/core/database/app_database.dart';
import 'package:ledgex/core/domain/settings_enums.dart';
import 'package:ledgex/features/settings/data/drift_settings_repository.dart';

void main() {
  late AppDatabase db;
  late DriftSettingsRepository repo;

  setUp(() {
    db = AppDatabase(NativeDatabase.memory());
    repo = DriftSettingsRepository(db);
  });
  tearDown(() => db.close());

  test('defaults to system when nothing is stored', () async {
    expect(await repo.readThemePreference(), ThemePreference.system);
    expect(await repo.watchThemePreference().first, ThemePreference.system);
  });

  test('stores the preference in a single row', () async {
    await repo.setThemePreference(ThemePreference.dark);
    expect(await repo.readThemePreference(), ThemePreference.dark);

    await repo.setThemePreference(ThemePreference.light);
    expect(await repo.readThemePreference(), ThemePreference.light);
    expect(await db.select(db.appSettings).get(), hasLength(1));
  });

  test('stream emits changes', () async {
    final expectation = expectLater(
      repo.watchThemePreference(),
      emitsInOrder([ThemePreference.system, ThemePreference.dark]),
    );
    await Future<void>.delayed(Duration.zero);
    await repo.setThemePreference(ThemePreference.dark);
    await expectation;
  });
}
