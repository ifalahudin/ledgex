import 'package:flutter_test/flutter_test.dart';
import 'package:ledgex/core/domain/budget_progress.dart';

void main() {
  BudgetProgress p(int spent, [int limit = 1000]) =>
      BudgetProgress(limit: limit, spent: spent);

  test('remaining = limit − spent, negative when exceeded', () {
    expect(p(250).remaining, 750);
    expect(p(1000).remaining, 0);
    expect(p(1200).remaining, -200);
    expect(p(1200).overspent, 200);
    expect(p(300).overspent, 0);
  });

  test('ratio can exceed 1', () {
    expect(p(0).ratio, 0);
    expect(p(500).ratio, 0.5);
    expect(p(1500).ratio, 1.5);
  });

  test('levels: safe < 80% ≤ warning ≤ 100% < exceeded', () {
    expect(p(0).level, BudgetLevel.safe);
    expect(p(799).level, BudgetLevel.safe);
    expect(p(800).level, BudgetLevel.warning);
    expect(p(1000).level, BudgetLevel.warning); // sisa 0, belum negatif
    expect(p(1001).level, BudgetLevel.exceeded);
  });

  test('80% boundary is exact for amounts that do not divide evenly', () {
    // 80% dari 333 = 266,4 → 266 belum, 267 sudah peringatan.
    expect(p(266, 333).level, BudgetLevel.safe);
    expect(p(267, 333).level, BudgetLevel.warning);
  });
}
