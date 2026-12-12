import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../core/domain/settings_enums.dart';
import '../data/settings_repository_provider.dart';

part 'settings_providers.g.dart';

/// Tema yang dibaca sebelum `runApp` (lihat `main.dart`), dipakai selama
/// [themePreferenceProvider] belum memuat agar tidak ada kedipan tema.
@Riverpod(keepAlive: true)
ThemePreference initialThemePreference(Ref ref) => defaultThemePreference;

@Riverpod(keepAlive: true)
Stream<ThemePreference> themePreference(Ref ref) {
  return ref.watch(settingsRepositoryProvider).watchThemePreference();
}

/// Tema yang sedang berlaku (tersimpan, atau nilai awal saat memuat).
@Riverpod(keepAlive: true)
ThemePreference currentThemePreference(Ref ref) {
  return ref.watch(themePreferenceProvider).value ??
      ref.watch(initialThemePreferenceProvider);
}
