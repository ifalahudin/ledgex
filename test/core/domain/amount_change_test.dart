import 'package:flutter_test/flutter_test.dart';
import 'package:ledgex/core/domain/amount_change.dart';
import 'package:ledgex/core/utils/percent_formatter.dart';

void main() {
  AmountChange c(int current, int previous) =>
      AmountChange(current: current, previous: previous);

  group('AmountChange', () {
    test('increase', () {
      final change = c(1200000, 1000000);
      expect(change.difference, 200000);
      expect(change.ratio, closeTo(0.2, 1e-9));
      expect(change.direction, ChangeDirection.up);
    });

    test('decrease, including down to zero', () {
      expect(c(750, 1000).difference, -250);
      expect(c(750, 1000).ratio, -0.25);
      expect(c(750, 1000).direction, ChangeDirection.down);
      expect(c(0, 1000).ratio, -1);
    });

    test('previous month 0: no division, ratio undefined', () {
      final change = c(500000, 0);
      expect(change.difference, 500000);
      expect(change.ratio, isNull);
      expect(change.direction, ChangeDirection.up);
      expect(PercentFormatter.change(change.ratio), '—');
    });

    test('both zero', () {
      final change = c(0, 0);
      expect(change.ratio, isNull);
      expect(change.direction, ChangeDirection.same);
      expect(change.isEmpty, isTrue);
    });

    test('unchanged', () {
      expect(c(500, 500).direction, ChangeDirection.same);
      expect(c(500, 500).ratio, 0);
    });
  });

  group('PercentFormatter.change', () {
    test('signed, rounded percent', () {
      expect(PercentFormatter.change(0.2), '+20%');
      expect(PercentFormatter.change(-0.25), '-25%');
      expect(PercentFormatter.change(0.004), '0%');
      expect(PercentFormatter.change(0), '0%');
      expect(PercentFormatter.change(1.5), '+150%');
      expect(PercentFormatter.change(1 / 3), '+33%');
    });

    test('null → em dash', () {
      expect(PercentFormatter.change(null), '—');
    });
  });
}
