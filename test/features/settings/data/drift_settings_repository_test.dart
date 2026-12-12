import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ledgex/core/database/app_database.dart';
import 'package:ledgex/core/domain/settings_enums.dart';
import 'package:ledgex/features/settings/data/drift_settings_repository.dart';
import 'package:ledgex/features/settings/domain/app_preferences.dart';

void main() {
  late AppDatabase db;
  late DriftSettingsRepository repo;

  setUp(() {
    db = AppDatabase(NativeDatabase.memory());
    repo = DriftSettingsRepository(db);
  });
  tearDown(() => db.close());

  test('defaults: light, Indonesian, intro not seen', () async {
    const expected = AppPreferences(
      theme: ThemePreference.light,
      language: AppLanguage.id,
      onboardingCompleted: false,
    );
    expect(await repo.readPreferences(), expected);
    expect(await repo.watchPreferences().first, expected);
  });

  test('stores every setting in a single row', () async {
    await repo.setThemePreference(ThemePreference.dark);
    await repo.setLanguage(AppLanguage.en);
    await repo.completeOnboarding();
    expect(
      await repo.readPreferences(),
      const AppPreferences(
        theme: ThemePreference.dark,
        language: AppLanguage.en,
        onboardingCompleted: true,
      ),
    );

    await repo.setThemePreference(ThemePreference.light);
    expect((await repo.readPreferences()).theme, ThemePreference.light);
    expect(await db.select(db.appSettings).get(), hasLength(1));
  });

  test('the first write keeps the light default for the theme', () async {
    // Kolom tema punya DEFAULT 'system' di skema; repository harus menulis
    // default aplikasi (terang) saat yang diubah bukan tema.
    await repo.setLanguage(AppLanguage.en);
    expect((await repo.readPreferences()).theme, ThemePreference.light);
  });

  test('stream emits changes', () async {
    final expectation = expectLater(
      repo.watchPreferences().map((p) => p.theme),
      emitsInOrder([ThemePreference.light, ThemePreference.dark]),
    );
    await Future<void>.delayed(Duration.zero);
    await repo.setThemePreference(ThemePreference.dark);
    await expectation;
  });
}
