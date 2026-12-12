import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../core/domain/budget_progress.dart';
import '../../../core/utils/month_range.dart';
import 'budget_exceptions.dart';

part 'budget.freezed.dart';

/// Budget satu bulan beserta pemakaiannya.
///
/// [categoryId] null = budget total bulan itu; selain itu budget untuk satu
/// kategori pengeluaran.
@freezed
abstract class Budget with _$Budget {
  const Budget._();

  const factory Budget({
    required String id,
    required MonthRange month,
    String? categoryId,
    String? categoryName,
    String? categoryIcon,

    /// `true` jika kategorinya sudah dihapus (budget tetap tampil).
    @Default(false) bool categoryDeleted,
    required int limit,

    /// Σ pengeluaran bulan itu (untuk kategori ini, atau semua kategori
    /// jika budget total).
    required int spent,
  }) = _Budget;

  bool get isTotal => categoryId == null;

  BudgetProgress get progress => BudgetProgress(limit: limit, spent: spent);
}

/// Semua budget aktif dalam satu bulan.
@freezed
abstract class MonthlyBudget with _$MonthlyBudget {
  const MonthlyBudget._();

  const factory MonthlyBudget({
    Budget? total,
    @Default(<Budget>[]) List<Budget> categories,
  }) = _MonthlyBudget;

  bool get isEmpty => total == null && categories.isEmpty;

  /// Jumlah budget per kategori.
  int get allocated => categories.fold(0, (sum, b) => sum + b.limit);

  /// `true` jika jumlah budget per kategori melebihi budget total.
  bool get overAllocated {
    final total = this.total;
    return total != null && allocated > total.limit;
  }

  /// ID kategori yang sudah punya budget di bulan ini.
  Set<String> get budgetedCategoryIds => {
    for (final b in categories) ?b.categoryId,
  };
}

/// Isian untuk membuat budget baru.
@freezed
abstract class BudgetDraft with _$BudgetDraft {
  const BudgetDraft._();

  const factory BudgetDraft({
    required MonthRange month,

    /// null = budget total.
    String? categoryId,
    required int amount,
  }) = _BudgetDraft;

  /// Validasi struktural (tanpa database).
  BudgetInvalidReason? validate() =>
      amount <= 0 ? BudgetInvalidReason.nonPositiveAmount : null;
}
