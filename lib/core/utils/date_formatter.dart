import 'package:intl/intl.dart';

/// Format tanggal standar aplikasi. Butuh `initializeDateFormatting('id_ID')`
/// di `main()` untuk format yang memakai nama bulan/hari.
abstract final class DateFormatter {
  /// Format numerik untuk tampilan dan CSV: `31-12-2026`.
  static const pattern = 'dd-MM-yyyy';

  static final _numeric = DateFormat(pattern);
  static final _numericShape = RegExp(r'^\d{2}-\d{2}-\d{4}$');
  static final _long = DateFormat('d MMMM yyyy', 'id_ID');
  static final _monthYear = DateFormat('MMMM yyyy', 'id_ID');
  static final _dayHeader = DateFormat('EEEE, d MMMM yyyy', 'id_ID');

  /// `Sabtu, 12 Desember 2026`.
  static String dayHeader(DateTime date) => _dayHeader.format(date.toLocal());

  /// `31-12-2026`. Waktu UTC dikonversi ke lokal lebih dulu.
  static String numeric(DateTime date) => _numeric.format(date.toLocal());

  /// `31 Desember 2026`.
  static String long(DateTime date) => _long.format(date.toLocal());

  /// `Desember 2026`.
  static String monthYear(DateTime date) => _monthYear.format(date.toLocal());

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
