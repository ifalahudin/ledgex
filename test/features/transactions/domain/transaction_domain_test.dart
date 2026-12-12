import 'package:flutter_test/flutter_test.dart';
import 'package:ledgex/core/domain/finance_enums.dart';
import 'package:ledgex/core/utils/currency_formatter.dart';
import 'package:ledgex/core/utils/month_range.dart';
import 'package:ledgex/features/transactions/domain/monthly_summary.dart';
import 'package:ledgex/features/transactions/domain/transaction.dart';
import 'package:ledgex/features/transactions/domain/transaction_exceptions.dart';

TransactionDetails tx(
  String id,
  TransactionType type,
  int amount,
  DateTime date,
) => TransactionDetails(
  id: id,
  type: type,
  amount: amount,
  date: date,
  accountId: 'a',
  accountName: 'Tunai',
);

void main() {
  group('TransactionDraft.validate', () {
    final base = TransactionDraft(
      type: TransactionType.expense,
      amount: 1000,
      date: DateTime(2026, 12, 1),
      accountId: 'a',
      categoryId: 'c',
    );

    test('valid expense', () => expect(base.validate(), isNull));

    test('amount must be positive', () {
      expect(
        base.copyWith(amount: 0).validate(),
        TransactionInvalidReason.nonPositiveAmount,
      );
    });

    test('income/expense needs category', () {
      expect(
        base.copyWith(categoryId: null).validate(),
        TransactionInvalidReason.missingCategory,
      );
    });

    test('transfer needs a different destination', () {
      final transfer = base.copyWith(type: TransactionType.transfer);
      expect(transfer.validate(), TransactionInvalidReason.missingDestination);
      expect(
        transfer.copyWith(toAccountId: 'a').validate(),
        TransactionInvalidReason.sameAccount,
      );
      expect(transfer.copyWith(toAccountId: 'b').validate(), isNull);
    });

    test('normalized clears irrelevant fields and blank note', () {
      final transfer = base
          .copyWith(
            type: TransactionType.transfer,
            toAccountId: 'b',
            note: '   ',
          )
          .normalized();
      expect(transfer.categoryId, isNull);
      expect(transfer.note, isNull);

      final expense = base
          .copyWith(toAccountId: 'b', note: ' kopi ')
          .normalized();
      expect(expense.toAccountId, isNull);
      expect(expense.note, 'kopi');
    });
  });

  test('netAmount: +income, -expense, 0 transfer', () {
    final d = DateTime(2026);
    expect(tx('1', TransactionType.income, 500, d).netAmount, 500);
    expect(tx('2', TransactionType.expense, 200, d).netAmount, -200);
    expect(tx('3', TransactionType.transfer, 300, d).netAmount, 0);
  });

  test('groupByDay keeps order and computes daily net', () {
    final days = groupByDay([
      tx('1', TransactionType.expense, 20000, DateTime(2026, 12, 5, 20)),
      tx('2', TransactionType.income, 50000, DateTime(2026, 12, 5, 8)),
      tx('3', TransactionType.transfer, 10000, DateTime(2026, 12, 4, 9)),
      tx('4', TransactionType.expense, 5000, DateTime(2026, 12, 4, 7)),
    ]);

    expect(days.map((d) => d.date), [
      DateTime(2026, 12, 5),
      DateTime(2026, 12, 4),
    ]);
    expect(days[0].items.map((t) => t.id), ['1', '2']);
    expect(days[0].net, 30000);
    expect(days[1].net, -5000);
  });

  group('MonthlySummary', () {
    test('net and spentRatio', () {
      const s = MonthlySummary(income: 1000000, expense: 250000);
      expect(s.net, 750000);
      expect(s.spentRatio, 0.25);
      expect(s.isEmpty, isFalse);
    });

    test('spentRatio is null without income and can exceed 1', () {
      expect(const MonthlySummary(expense: 10).spentRatio, isNull);
      expect(const MonthlySummary(income: 100, expense: 150).spentRatio, 1.5);
      expect(const MonthlySummary().isEmpty, isTrue);
    });
  });

  group('foldCategoryTotals', () {
    CategoryTotal t(String name, int amount) =>
        CategoryTotal(name: name, icon: 'bolt', amount: amount);

    test('keeps list when within maxRows', () {
      final list = [t('A', 3), t('B', 2)];
      expect(foldCategoryTotals(list, maxRows: 5), list);
    });

    test('folds the tail into one "other" row', () {
      final folded = foldCategoryTotals([
        t('A', 50),
        t('B', 40),
        t('C', 30),
        t('D', 20),
        t('E', 10),
        t('F', 5),
      ]);
      expect(folded, hasLength(5));
      expect(folded.take(4).map((r) => r.name), ['A', 'B', 'C', 'D']);
      expect(folded.last.isOther, isTrue);
      expect(folded.last.amount, 15);
      expect(folded.last.otherCount, 2);
    });
  });

  group('MonthRange', () {
    test('covers [start, end) in local time', () {
      final dec = MonthRange.of(DateTime(2026, 12, 31, 23, 59));
      expect(dec.start, DateTime(2026, 12));
      expect(dec.end, DateTime(2027));
      expect(dec.contains(DateTime(2026, 12, 31, 23, 59, 59)), isTrue);
      expect(dec.contains(DateTime(2027)), isFalse);
    });

    test('previous / next cross year boundaries', () {
      final jan = MonthRange.of(DateTime(2027, 1, 15));
      expect(jan.previous, MonthRange.of(DateTime(2026, 12)));
      expect(jan.previous.next, jan);
      expect(jan.isAfter(jan.previous), isTrue);
    });
  });

  test('CurrencyFormatter.signed', () {
    expect(CurrencyFormatter.signed(5000), '+Rp5.000');
    expect(CurrencyFormatter.signed(-5000), '-Rp5.000');
    expect(CurrencyFormatter.signed(0), 'Rp0');
  });
}
