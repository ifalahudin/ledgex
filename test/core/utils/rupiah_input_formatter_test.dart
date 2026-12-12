import 'package:flutter_test/flutter_test.dart';
import 'package:ledgex/core/utils/rupiah_input_formatter.dart';

void main() {
  String type(RupiahInputFormatter f, String text, {String old = ''}) {
    return f
        .formatEditUpdate(
          TextEditingValue(text: old),
          TextEditingValue(text: text),
        )
        .text;
  }

  const positive = RupiahInputFormatter();
  const signed = RupiahInputFormatter(allowNegative: true);

  test('adds thousand separators', () {
    expect(type(positive, '1500000'), '1.500.000');
    expect(type(positive, '1.500.0001'), '15.000.001');
  });

  test('strips leading zeros and non-digits', () {
    expect(type(positive, '000123'), '123');
    expect(type(positive, '0'), '0');
    expect(type(positive, 'Rp 12a3'), '123');
    expect(type(positive, ''), '');
  });

  test('ignores minus unless allowed', () {
    expect(type(positive, '-5000'), '5.000');
    expect(type(signed, '-5000'), '-5.000');
    expect(type(signed, '-'), '-');
  });

  test('rejects input longer than maxDigits', () {
    final tooLong = '9' * (RupiahInputFormatter.maxDigits + 1);
    expect(type(positive, tooLong, old: '1'), '1');
  });

  test('parse reads formatted values', () {
    expect(RupiahInputFormatter.parse('1.500.000'), 1500000);
    expect(RupiahInputFormatter.parse('-5.000'), -5000);
    expect(RupiahInputFormatter.parse(''), isNull);
    expect(RupiahInputFormatter.parse('-'), isNull);
  });
}
