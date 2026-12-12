import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../core/domain/amount_change.dart';
import '../../transactions/domain/monthly_summary.dart';

part 'expense_recap.freezed.dart';

/// Pengeluaran satu kategori: bulan ini vs bulan lalu.
@freezed
abstract class CategoryChange with _$CategoryChange {
  const factory CategoryChange({
    String? categoryId,
    required String name,
    required String icon,
    required AmountChange change,
  }) = _CategoryChange;
}

/// Rekap pengeluaran bulan ini dibanding bulan sebelumnya.
@freezed
abstract class ExpenseRecap with _$ExpenseRecap {
  const ExpenseRecap._();

  const factory ExpenseRecap({
    required AmountChange total,
    @Default(<CategoryChange>[]) List<CategoryChange> categories,
  }) = _ExpenseRecap;

  /// Menggabungkan ringkasan dua bulan. Kategori yang hanya muncul di salah
  /// satu bulan tetap ikut (nominal bulan lainnya 0).
  ///
  /// Urutan: pengeluaran bulan ini terbesar, lalu bulan lalu terbesar,
  /// lalu nama.
  factory ExpenseRecap.fromSummaries({
    required MonthlySummary current,
    required MonthlySummary previous,
  }) {
    final rows = <String, CategoryChange>{};
    String keyOf(CategoryTotal t) => t.categoryId ?? t.name;

    for (final t in current.expenseByCategory) {
      rows[keyOf(t)] = CategoryChange(
        categoryId: t.categoryId,
        name: t.name,
        icon: t.icon,
        change: AmountChange(current: t.amount, previous: 0),
      );
    }
    for (final t in previous.expenseByCategory) {
      final existing = rows[keyOf(t)];
      rows[keyOf(t)] = existing == null
          ? CategoryChange(
              categoryId: t.categoryId,
              name: t.name,
              icon: t.icon,
              change: AmountChange(current: 0, previous: t.amount),
            )
          : existing.copyWith(
              change: existing.change.copyWith(previous: t.amount),
            );
    }

    final categories = rows.values.toList()
      ..sort((a, b) {
        final byCurrent = b.change.current.compareTo(a.change.current);
        if (byCurrent != 0) return byCurrent;
        final byPrevious = b.change.previous.compareTo(a.change.previous);
        if (byPrevious != 0) return byPrevious;
        return a.name.compareTo(b.name);
      });

    return ExpenseRecap(
      total: AmountChange(current: current.expense, previous: previous.expense),
      categories: categories,
    );
  }

  /// Nominal terbesar di semua kategori & kedua bulan (skala bar).
  int get maxCategoryAmount => categories.fold(0, (max, c) {
    final m = c.change.current > c.change.previous
        ? c.change.current
        : c.change.previous;
    return m > max ? m : max;
  });
}
