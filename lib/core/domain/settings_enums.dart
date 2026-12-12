/// Pilihan tema aplikasi. Disimpan sebagai teks nama enum di tabel
/// `app_settings`; **jangan rename** tanpa migration.
enum ThemePreference {
  /// Mengikuti pengaturan sistem (default).
  system,
  light,
  dark,
}
