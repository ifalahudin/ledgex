import '../../../core/domain/settings_enums.dart';
import 'app_preferences.dart';

/// Pengaturan aplikasi yang disimpan lokal. Jika belum pernah diubah,
/// nilainya default [AppPreferences] (terang, bahasa Indonesia, intro
/// belum dilihat).
abstract interface class SettingsRepository {
  Stream<AppPreferences> watchPreferences();

  Future<AppPreferences> readPreferences();

  Future<void> setThemePreference(ThemePreference preference);

  Future<void> setLanguage(AppLanguage language);

  /// Menandai intro sudah selesai (atau dilewati).
  Future<void> completeOnboarding();
}
