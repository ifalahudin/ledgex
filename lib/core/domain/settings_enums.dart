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
/// DEFAULT 'system', jadi repository selalu menulis tema secara eksplisit
/// saat membuat baris. Yang berlaku adalah konstanta ini.
const defaultThemePreference = ThemePreference.light;

/// Bahasa UI. Disimpan sebagai teks nama enum (sejak skema v4);
/// **jangan rename** tanpa migration.
enum AppLanguage {
  /// Bahasa Indonesia (default).
  id,

  /// English.
  en,
}

const defaultLanguage = AppLanguage.id;
