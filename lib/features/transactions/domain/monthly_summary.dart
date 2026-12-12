import 'package:freezed_annotation/freezed_annotation.dart';

part 'monthly_summary.freezed.dart';

/// Total nominal satu kategori dalam suatu periode.
@freezed
abstract class CategoryTotal with _$CategoryTotal {
  const factory CategoryTotal({
    String? categoryId,
    required String name,
    required String icon,
    required int amount,

    /// `true` untuk baris gabungan "kategori lain" hasil [foldCategoryTotals].
    @Default(false) bool isOther,

    /// Jumlah kategori yang digabung (hanya untuk [isOther]).
    @Default(0) int otherCount,
  }) = _CategoryTotal;
}

/// Ringkasan pemasukan & pengeluaran satu bulan. Transfer tidak dihitung.
@freezed
abstract class MonthlySummary with _$MonthlySummary {
  const factory MonthlySummary({
    @Default(0) int income,
    @Default(0) int expense,

    /// Urut dari nominal terbesar.
    @Default([]) List<CategoryTotal> expenseByCategory,

    /// Urut dari nominal terbesar.
    @Default([]) List<CategoryTotal> incomeByCategory,
  }) = _MonthlySummary;

  const MonthlySummary._();

  /// Selisih: pemasukan − pengeluaran. Negatif berarti defisit.
  int get net => income - expense;

  /// Porsi pemasukan yang terpakai (`expense / income`), bisa > 1.
  /// `null` jika tidak ada pemasukan.
  double? get spentRatio => income == 0 ? null : expense / income;

  bool get isEmpty => income == 0 && expense == 0;
}

/// Menyisakan maksimal [maxRows] baris: jika lebih, (maxRows − 1) kategori
/// terbesar dipertahankan dan sisanya digabung jadi satu baris `isOther`.
/// [totals] harus sudah urut dari terbesar.
List<CategoryTotal> foldCategoryTotals(
  List<CategoryTotal> totals, {
  int maxRows = 5,
}) {
  assert(maxRows >= 2, 'maxRows minimal 2');
  if (totals.length <= maxRows) return totals;
  final kept = totals.take(maxRows - 1).toList();
  final rest = totals.skip(maxRows - 1);
  return [
    ...kept,
    CategoryTotal(
      name: '',
      icon: 'more_horiz',
      amount: rest.fold(0, (sum, t) => sum + t.amount),
      isOther: true,
      otherCount: rest.length,
    ),
  ];
}
