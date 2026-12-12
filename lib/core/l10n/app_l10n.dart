import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';

import '../domain/settings_enums.dart';
import '../utils/date_formatter.dart';

/// Teks UI dalam bahasa aktif (Indonesia / English).
///
/// Setiap teks ditulis **berpasangan** lewat [tr], jadi tidak ada teks yang
/// lupa diterjemahkan. Teks dikelompokkan per fitur sebagai extension
/// (misal `AccountsL10n` di `features/accounts/presentation/`); teks yang
/// dipakai lintas fitur ada di `core/l10n/`.
///
/// Akses di widget lewat `context.l10n`.
@immutable
class AppL10n {
  const AppL10n(this.language);

  final AppLanguage language;

  static const delegate = _AppL10nDelegate();

  static const supportedLocales = [Locale('id', 'ID'), Locale('en', 'US')];

  static Locale localeOf(AppLanguage language) => switch (language) {
    AppLanguage.id => const Locale('id', 'ID'),
    AppLanguage.en => const Locale('en', 'US'),
  };

  static AppL10n of(BuildContext context) =>
      Localizations.of<AppL10n>(context, AppL10n) ??
      const AppL10n(defaultLanguage);

  bool get isEnglish => language == AppLanguage.en;

  /// Locale `intl` untuk nama bulan/hari.
  String get intlLocale => isEnglish ? 'en_US' : 'id_ID';

  /// Memilih teks sesuai bahasa aktif.
  String tr(String id, String en) => isEnglish ? en : id;

  /// Jumlah + kata benda. Bahasa Inggris membedakan tunggal/jamak
  /// (`1 transaction`, `2 transactions`), bahasa Indonesia tidak.
  String count(int n, String id, String enOne, String enMany) =>
      isEnglish ? '$n ${n == 1 ? enOne : enMany}' : '$n $id';
}

extension AppL10nContext on BuildContext {
  AppL10n get l10n => AppL10n.of(this);
}

class _AppL10nDelegate extends LocalizationsDelegate<AppL10n> {
  const _AppL10nDelegate();

  @override
  bool isSupported(Locale locale) =>
      AppLanguage.values.any((l) => l.name == locale.languageCode);

  @override
  Future<AppL10n> load(Locale locale) {
    final l10n = AppL10n(
      AppLanguage.values.asNameMap()[locale.languageCode] ?? defaultLanguage,
    );
    // Format tanggal bernama (bulan/hari) mengikuti bahasa UI.
    DateFormatter.locale = l10n.intlLocale;
    return SynchronousFuture(l10n);
  }

  @override
  bool shouldReload(_AppL10nDelegate old) => false;
}
