import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../core/domain/settings_enums.dart';
import '../data/settings_repository_provider.dart';
import '../domain/app_preferences.dart';

part 'settings_providers.g.dart';

/// Pengaturan yang dibaca sebelum `runApp` (lihat `main.dart`), dipakai
/// selama [preferencesProvider] belum memuat agar tema & bahasa tidak
/// berkedip dan rute awal (intro atau Beranda) sudah pasti.
///
/// `main.dart` **selalu** meng-override provider ini. Nilai bawaan hanya
/// dipakai jika tidak di-override (test): intro dianggap sudah dilihat.
@Riverpod(keepAlive: true)
AppPreferences initialPreferences(Ref ref) =>
    const AppPreferences(onboardingCompleted: true);

@Riverpod(keepAlive: true)
Stream<AppPreferences> preferences(Ref ref) {
  return ref.watch(settingsRepositoryProvider).watchPreferences();
}

/// Pengaturan yang sedang berlaku (tersimpan, atau nilai awal saat memuat).
@Riverpod(keepAlive: true)
AppPreferences currentPreferences(Ref ref) {
  return ref.watch(preferencesProvider).value ??
      ref.watch(initialPreferencesProvider);
}

/// Aksi mengubah pengaturan. Setiap aksi mengembalikan `false` jika gagal
/// disimpan, supaya UI bisa memberi tahu user (bukan gagal diam-diam).
@riverpod
class SettingsController extends _$SettingsController {
  @override
  FutureOr<void> build() {}

  Future<bool> setTheme(ThemePreference theme) => _run(
    () => ref.read(settingsRepositoryProvider).setThemePreference(theme),
  );

  Future<bool> setLanguage(AppLanguage language) =>
      _run(() => ref.read(settingsRepositoryProvider).setLanguage(language));

  Future<bool> completeOnboarding() =>
      _run(() => ref.read(settingsRepositoryProvider).completeOnboarding());

  Future<bool> _run(Future<void> Function() action) async {
    final result = await AsyncValue.guard<void>(action);
    if (ref.mounted) state = result;
    return !result.hasError;
  }
}
