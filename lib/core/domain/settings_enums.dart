/// Pilihan tema aplikasi. Disimpan sebagai teks nama enum di tabel
/// `app_settings`; **jangan rename** tanpa migration.
enum ThemePreference {
  /// Mengikuti pengaturan sistem.
  system,
  light,
  dark,
}

/// Tema saat user belum pernah mengubahnya: **terang**, apa pun tema sistem.
///
/// Catatan: kolom `app_settings.theme_preference` di skema masih punya
/// DEFAULT 'system', tapi tidak pernah dipakai karena repository selalu
/// menulis nilai eksplisit. Yang berlaku adalah konstanta ini.
const defaultThemePreference = ThemePreference.light;
