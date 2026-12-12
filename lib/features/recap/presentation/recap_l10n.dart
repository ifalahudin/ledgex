import '../../../core/l10n/app_l10n.dart';

/// Teks fitur Rekap.
extension RecapL10n on AppL10n {
  String get recapTitle => tr('Rekap Bulanan', 'Monthly Recap');
  String get recapLoadError => tr('Gagal memuat rekap', 'Failed to load recap');
  String get recapPerCategory => tr('Per Kategori', 'By Category');
  String get noExpensesBothMonths => tr(
    'Belum ada pengeluaran di kedua bulan.',
    'No expenses in either month.',
  );
  String expensesIn(String month) =>
      tr('Pengeluaran $month', 'Expenses in $month');
}
