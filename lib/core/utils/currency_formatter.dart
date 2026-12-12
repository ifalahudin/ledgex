import 'package:intl/intl.dart';

/// Satu-satunya tempat untuk memformat nominal Rupiah.
///
/// Nominal selalu `int` dalam satuan Rupiah (1 = Rp1).
abstract final class CurrencyFormatter {
  static final _rupiah = NumberFormat.currency(
    locale: 'id_ID',
    symbol: 'Rp',
    decimalDigits: 0,
  );

  static final _plain = NumberFormat.decimalPattern('id_ID');

  /// `1250000` → `Rp1.250.000`, `-5000` → `-Rp5.000`.
  static String rupiah(int amount) => _rupiah.format(amount);

  /// Dengan tanda eksplisit: `5000` → `+Rp5.000`, `-5000` → `-Rp5.000`,
  /// `0` → `Rp0`.
  static String signed(int amount) =>
      amount > 0 ? '+${rupiah(amount)}' : rupiah(amount);

  /// `1250000` → `1.250.000` (tanpa simbol, untuk field input).
  static String thousands(int amount) => _plain.format(amount);

  /// Kebalikan dari [thousands]: `'1.250.000'` → `1250000`.
  /// Mengembalikan `null` jika tidak ada digit.
  static int? parse(String text) {
    final digits = text.replaceAll(RegExp(r'[^0-9]'), '');
    if (digits.isEmpty) return null;
    return int.parse(digits);
  }
}
