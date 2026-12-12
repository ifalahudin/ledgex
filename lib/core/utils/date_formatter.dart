import 'package:intl/intl.dart';

/// Format tanggal standar aplikasi. Butuh `initializeDateFormatting()`
/// di `main()` untuk format yang memakai nama bulan/hari.
abstract final class DateFormatter {
  /// Format numerik untuk tampilan dan CSV: `31-12-2026`. Tidak bergantung
  /// bahasa.
  static const pattern = 'dd-MM-yyyy';

  /// Locale `intl` untuk nama bulan/hari. Diatur oleh `AppL10n` saat
  /// bahasa UI berganti; default bahasa Indonesia.
  static String locale = 'id_ID';

  static final _numeric = DateFormat(pattern);
  static final _numericShape = RegExp(r'^\d{2}-\d{2}-\d{4}$');
  static final _cache = <(String, String), DateFormat>{};

  static DateFormat _named(String skeleton) => _cache.putIfAbsent((
    skeleton,
    locale,
  ), () => DateFormat(skeleton, locale));

  /// `Sabtu, 12 Desember 2026` / `Saturday, 12 December 2026`.
  static String dayHeader(DateTime date) =>
      _named('EEEE, d MMMM yyyy').format(date.toLocal());

  /// `31-12-2026`. Waktu UTC dikonversi ke lokal lebih dulu.
  static String numeric(DateTime date) => _numeric.format(date.toLocal());

  /// `31 Desember 2026` / `31 December 2026`.
  static String long(DateTime date) =>
      _named('d MMMM yyyy').format(date.toLocal());

  /// `Desember 2026` / `December 2026`.
  static String monthYear(DateTime date) =>
      _named('MMMM yyyy').format(date.toLocal());

  /// Parsing ketat format [pattern]; `null` jika tidak valid.
  static DateTime? tryParseNumeric(String text) {
    final value = text.trim();
    // parseStrict intl masih menerima jumlah digit yang berbeda
    // (misal "1-12-26" → tahun 26), jadi bentuknya dicek dulu.
    if (!_numericShape.hasMatch(value)) return null;
    try {
      return _numeric.parseStrict(value);
    } on FormatException {
      return null;
    }
  }
}
