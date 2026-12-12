import 'package:flutter/services.dart';

import 'currency_formatter.dart';

/// Memformat input nominal menjadi ribuan saat diketik: `1500000` →
/// `1.500.000`. Jika [allowNegative], tanda `-` di depan dipertahankan.
class RupiahInputFormatter extends TextInputFormatter {
  const RupiahInputFormatter({this.allowNegative = false});

  final bool allowNegative;

  /// Batas digit (± 999 triliun) agar tetap aman sebagai `int`.
  static const maxDigits = 15;

  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    final negative = allowNegative && newValue.text.trimLeft().startsWith('-');
    final digits = newValue.text
        .replaceAll(RegExp(r'[^0-9]'), '')
        .replaceFirst(RegExp(r'^0+(?=\d)'), '');
    if (digits.length > maxDigits) return oldValue;

    final sign = negative ? '-' : '';
    final text = digits.isEmpty
        ? sign
        : '$sign${CurrencyFormatter.thousands(int.parse(digits))}';
    return TextEditingValue(
      text: text,
      selection: TextSelection.collapsed(offset: text.length),
    );
  }

  /// Membaca nilai dari teks hasil formatter ini. `null` jika kosong.
  static int? parse(String text) {
    final value = CurrencyFormatter.parse(text);
    if (value == null) return null;
    return text.trimLeft().startsWith('-') ? -value : value;
  }
}
