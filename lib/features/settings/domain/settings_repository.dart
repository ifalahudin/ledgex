import '../../../core/domain/settings_enums.dart';

/// Pengaturan aplikasi yang disimpan lokal.
abstract interface class SettingsRepository {
  /// [defaultThemePreference] (terang) jika belum pernah diubah.
  Stream<ThemePreference> watchThemePreference();

  Future<ThemePreference> readThemePreference();

  Future<void> setThemePreference(ThemePreference preference);
}
