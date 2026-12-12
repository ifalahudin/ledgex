import 'package:drift/drift.dart';

import '../../../core/database/app_database.dart';
import '../../../core/domain/settings_enums.dart';
import '../domain/app_preferences.dart';
import '../domain/settings_repository.dart';

/// Pengaturan disimpan di satu baris tabel `app_settings`. Baris dibuat
/// saat pertama kali ada pengaturan yang diubah.
class DriftSettingsRepository implements SettingsRepository {
  DriftSettingsRepository(this._db);

  final AppDatabase _db;

  SimpleSelectStatement<$AppSettingsTable, AppSettingsRow> get _current =>
      _db.select(_db.appSettings)
        ..where((s) => s.deletedAt.isNull())
        ..orderBy([(s) => OrderingTerm.asc(s.createdAt)])
        ..limit(1);

  @override
  Stream<AppPreferences> watchPreferences() =>
      _current.watchSingleOrNull().map(_toPreferences);

  @override
  Future<AppPreferences> readPreferences() async =>
      _toPreferences(await _current.getSingleOrNull());

  @override
  Future<void> setThemePreference(ThemePreference preference) =>
      _write(AppSettingsCompanion(themePreference: Value(preference)));

  @override
  Future<void> setLanguage(AppLanguage language) =>
      _write(AppSettingsCompanion(language: Value(language)));

  @override
  Future<void> completeOnboarding() =>
      _write(const AppSettingsCompanion(onboardingCompleted: Value(true)));

  /// Baris tanpa pengaturan tersimpan memakai nilai default. Tema ditulis
  /// eksplisit saat baris dibuat, karena DEFAULT kolomnya ('system')
  /// berbeda dengan [defaultThemePreference].
  Future<void> _write(AppSettingsCompanion changes) {
    return _db.transaction(() async {
      final row = await _current.getSingleOrNull();
      if (row == null) {
        await _db
            .into(_db.appSettings)
            .insert(
              changes.copyWith(
                themePreference: changes.themePreference.present
                    ? changes.themePreference
                    : const Value(defaultThemePreference),
              ),
            );
        return;
      }
      await (_db.update(_db.appSettings)..where((s) => s.id.equals(row.id)))
          .write(changes.copyWith(updatedAt: Value(DateTime.now())));
    });
  }

  static AppPreferences _toPreferences(AppSettingsRow? row) => row == null
      ? const AppPreferences()
      : AppPreferences(
          theme: row.themePreference,
          language: row.language,
          onboardingCompleted: row.onboardingCompleted,
        );
}
