import 'package:flutter_test/flutter_test.dart';
import 'package:ledgex/core/utils/currency_formatter.dart';

void main() {
  group('CurrencyFormatter.rupiah', () {
    test('formats with thousand separators and no decimals', () {
      expect(CurrencyFormatter.rupiah(1250000), 'Rp1.250.000');
      expect(CurrencyFormatter.rupiah(0), 'Rp0');
      expect(CurrencyFormatter.rupiah(500), 'Rp500');
    });

    test('formats negative amounts', () {
      expect(CurrencyFormatter.rupiah(-5000), '-Rp5.000');
    });
  });

  group('CurrencyFormatter.thousands / parse', () {
    test('round-trips', () {
      final text = CurrencyFormatter.thousands(1250000);
      expect(text, '1.250.000');
      expect(CurrencyFormatter.parse(text), 1250000);
    });

    test('parse ignores Rp symbol and returns null when empty', () {
      expect(CurrencyFormatter.parse('Rp 15.000'), 15000);
      expect(CurrencyFormatter.parse(''), isNull);
      expect(CurrencyFormatter.parse('Rp'), isNull);
    });
  });
}
