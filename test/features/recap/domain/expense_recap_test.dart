import 'package:flutter_test/flutter_test.dart';
import 'package:ledgex/features/recap/domain/expense_recap.dart';
import 'package:ledgex/features/transactions/domain/monthly_summary.dart';

CategoryTotal t(String id, int amount) => CategoryTotal(
  categoryId: id,
  name: 'Cat $id',
  icon: 'bolt',
  amount: amount,
);

MonthlySummary expenses(List<CategoryTotal> totals) => MonthlySummary(
  expense: totals.fold(0, (s, t) => s + t.amount),
  expenseByCategory: totals,
);

void main() {
  test('merges both months by category and sorts by this month', () {
    final recap = ExpenseRecap.fromSummaries(
      current: expenses([t('a', 300), t('b', 100)]),
      previous: expenses([t('b', 400), t('c', 50)]),
    );

    expect(recap.total.current, 400);
    expect(recap.total.previous, 450);
    expect(recap.total.difference, -50);

    expect(recap.categories.map((c) => c.categoryId), ['a', 'b', 'c']);
    final a = recap.categories[0].change;
    final b = recap.categories[1].change;
    final c = recap.categories[2].change;
    expect((a.current, a.previous, a.ratio), (300, 0, null)); // baru: "—"
    expect((b.current, b.previous), (100, 400));
    expect(b.ratio, -0.75);
    expect((c.current, c.previous, c.ratio), (0, 50, -1));
    expect(recap.maxCategoryAmount, 400);
  });

  test('previous month empty: total percent undefined', () {
    final recap = ExpenseRecap.fromSummaries(
      current: expenses([t('a', 300)]),
      previous: const MonthlySummary(),
    );
    expect(recap.total.ratio, isNull);
    expect(recap.total.difference, 300);
  });

  test('both months empty', () {
    final recap = ExpenseRecap.fromSummaries(
      current: const MonthlySummary(),
      previous: const MonthlySummary(),
    );
    expect(recap.total.isEmpty, isTrue);
    expect(recap.categories, isEmpty);
    expect(recap.maxCategoryAmount, 0);
  });
}
