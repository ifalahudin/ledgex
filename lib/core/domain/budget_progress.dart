import 'package:freezed_annotation/freezed_annotation.dart';

part 'budget_progress.freezed.dart';

/// Tingkat pemakaian budget.
enum BudgetLevel {
  /// Pemakaian di bawah 80%.
  safe,

  /// Pemakaian ≥ 80% tapi belum melewati budget (sisa ≥ 0).
  warning,

  /// Budget terlampaui (sisa negatif).
  exceeded,
}

/// Pemakaian satu budget: batas, total pengeluaran, dan turunannya.
/// Sisa budget selalu dihitung, tidak pernah disimpan.
@freezed
abstract class BudgetProgress with _$BudgetProgress {
  const BudgetProgress._();

  /// [limit] selalu > 0 (dijaga CHECK constraint & repository).
  const factory BudgetProgress({required int limit, required int spent}) =
      _BudgetProgress;

  /// Batas peringatan: 80% budget (4/5).
  static const warningNumerator = 4;
  static const warningDenominator = 5;

  /// `limit − spent`; negatif saat budget terlampaui.
  int get remaining => limit - spent;

  /// Kelebihan pengeluaran (0 jika belum terlampaui).
  int get overspent => remaining < 0 ? -remaining : 0;

  /// Porsi terpakai; bisa > 1 saat terlampaui.
  double get ratio => limit <= 0 ? 0 : spent / limit;

  BudgetLevel get level {
    if (remaining < 0) return BudgetLevel.exceeded;
    // Perbandingan integer agar 80% tepat tidak meleset karena pembulatan.
    if (spent * warningDenominator >= limit * warningNumerator) {
      return BudgetLevel.warning;
    }
    return BudgetLevel.safe;
  }
}
