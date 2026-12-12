import '../../../core/l10n/app_l10n.dart';

/// Teks fitur Beranda.
extension HomeL10n on AppL10n {
  String get settingsTooltip => tr('Pengaturan', 'Settings');

  // Selisih bulan ini.
  String get netThisMonth => tr('Selisih Bulan Ini', 'Net This Month');
  String get netLabel => tr('Selisih', 'Net');
  String get incomeLabel => tr('Pemasukan', 'Income');
  String get expenseLabel => tr('Pengeluaran', 'Expenses');
  String get nothingThisMonth => tr(
    'Belum ada pemasukan atau pengeluaran bulan ini.',
    'No income or expenses this month yet.',
  );
  String get noIncomeAllDeficit => tr(
    'Belum ada pemasukan bulan ini, semua pengeluaran jadi defisit.',
    'No income this month yet, so all expenses are a deficit.',
  );
  String expensesExceedIncome(String percent) => tr(
    'Pengeluaran melebihi pemasukan $percent.',
    'Expenses exceed income by $percent.',
  );
  String incomeUsed(String percent) =>
      tr('$percent pemasukan sudah terpakai.', '$percent of income spent.');

  // Rincian kategori.
  String get noExpensesThisMonth =>
      tr('Belum ada pengeluaran bulan ini.', 'No expenses this month yet.');
  String get noIncomeThisMonth =>
      tr('Belum ada pemasukan bulan ini.', 'No income this month yet.');
  String otherCategories(int n) =>
      tr('Kategori lain ($n)', 'Other categories ($n)');

  // Budget.
  String get view => tr('Lihat', 'View');
  String get spentPrefix => tr('Terpakai ', 'Spent ');
  String ofAmount(String amount) => tr(' dari $amount', ' of $amount');
  String moreCategoriesNeedAttention(int n) => tr(
    '+$n kategori lain perlu diperhatikan',
    '+$n more ${n == 1 ? 'category needs' : 'categories need'} attention',
  );
  String get allCategoryBudgetsSafe => tr(
    'Semua budget kategori masih aman.',
    'All category budgets are on track.',
  );

  // Rekap.
  String get monthlyRecap => tr('Rekap Bulanan', 'Monthly Recap');
  String get viewDetails => tr('Lihat rincian', 'View details');
  String get spendingPrefix => tr('Pengeluaran ', 'Spending ');
  String versusIn(String amount, String month) =>
      tr(' vs $amount di $month', ' vs $amount in $month');

  // Transaksi terakhir.
  String get recentTransactions =>
      tr('Transaksi Terakhir', 'Recent Transactions');
  String get noTransactionsYet => tr(
    'Belum ada transaksi. Buka tab Transaksi lalu tekan "+" untuk mulai '
        'mencatat.',
    'No transactions yet. Open the Transactions tab and tap "+" to start.',
  );
}
