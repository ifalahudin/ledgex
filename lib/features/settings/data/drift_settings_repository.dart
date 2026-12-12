import 'package:drift/drift.dart';

import '../../../core/database/app_database.dart';
import '../../../core/domain/settings_enums.dart';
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
  Stream<ThemePreference> watchThemePreference() => _current
      .watchSingleOrNull()
      .map((row) => row?.themePreference ?? ThemePreference.system);

  @override
  Future<ThemePreference> readThemePreference() async =>
      (await _current.getSingleOrNull())?.themePreference ??
      ThemePreference.system;

  @override
  Future<void> setThemePreference(ThemePreference preference) {
    return _db.transaction(() async {
      final row = await _current.getSingleOrNull();
      if (row == null) {
        await _db
            .into(_db.appSettings)
            .insert(
              AppSettingsCompanion.insert(themePreference: Value(preference)),
            );
        return;
      }
      await (_db.update(
        _db.appSettings,
      )..where((s) => s.id.equals(row.id))).write(
        AppSettingsCompanion(
          themePreference: Value(preference),
          updatedAt: Value(DateTime.now()),
        ),
      );
    });
  }
}
