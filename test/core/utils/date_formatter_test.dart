import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:ledgex/core/utils/date_formatter.dart';

void main() {
  setUpAll(() => initializeDateFormatting('id_ID'));

  final date = DateTime(2026, 12, 5);

  test('numeric uses dd-MM-yyyy', () {
    expect(DateFormatter.numeric(date), '05-12-2026');
  });

  test('long and monthYear use Indonesian month names', () {
    expect(DateFormatter.long(date), '5 Desember 2026');
    expect(DateFormatter.monthYear(date), 'Desember 2026');
  });

  test('tryParseNumeric round-trips and rejects invalid input', () {
    expect(DateFormatter.tryParseNumeric('05-12-2026'), date);
    expect(DateFormatter.tryParseNumeric('2026-12-05'), isNull);
    expect(DateFormatter.tryParseNumeric('31-02-2026'), isNull);
    expect(DateFormatter.tryParseNumeric('abc'), isNull);
    // Harus persis dd-MM-yyyy: digit kurang ditolak.
    expect(DateFormatter.tryParseNumeric('1-12-26'), isNull);
    expect(DateFormatter.tryParseNumeric('5-12-2026'), isNull);
    expect(DateFormatter.tryParseNumeric('05-12-26'), isNull);
  });
}
