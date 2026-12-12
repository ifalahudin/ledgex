import '../domain/finance_enums.dart';
import 'app_l10n.dart';

/// Teks yang dipakai lintas fitur.
extension CommonL10n on AppL10n {
  // Aksi umum.
  String get save => tr('Simpan', 'Save');
  String get cancel => tr('Batal', 'Cancel');
  String get delete => tr('Hapus', 'Delete');
  String get undo => tr('Urungkan', 'Undo');
  String get ok => 'OK';
  String get retry => tr('Coba lagi', 'Try again');
  String get seeAll => tr('Lihat semua', 'See all');
  String get deletedSuffix => tr('(dihapus)', '(deleted)');

  String get genericError => tr(
    'Terjadi kesalahan, silakan coba lagi',
    'Something went wrong, please try again',
  );
  String get loadError => tr('Gagal memuat data', 'Failed to load data');
  String get amountMustBePositive =>
      tr('Nominal harus lebih dari Rp0', 'Amount must be more than Rp0');
  String get amountLabel => tr('Nominal', 'Amount');
  String get noteLabel => tr('Catatan (opsional)', 'Note (optional)');

  // Dialog hapus.
  String deleteTitle(String name) => tr('Hapus "$name"?', 'Delete "$name"?');

  // Navigasi bulan.
  String get previousMonth => tr('Bulan sebelumnya', 'Previous month');
  String get nextMonth => tr('Bulan berikutnya', 'Next month');

  // Label enum keuangan.
  String transactionType(TransactionType type) => switch (type) {
    TransactionType.expense => tr('Pengeluaran', 'Expense'),
    TransactionType.income => tr('Pemasukan', 'Income'),
    TransactionType.transfer => 'Transfer',
  };

  String categoryType(CategoryType type) => switch (type) {
    CategoryType.expense => tr('Pengeluaran', 'Expense'),
    CategoryType.income => tr('Pemasukan', 'Income'),
  };

  String accountType(AccountType type) => switch (type) {
    AccountType.cash => tr('Tunai', 'Cash'),
    AccountType.bank => 'Bank',
    AccountType.ewallet => 'E-Wallet',
    AccountType.other => tr('Lainnya', 'Other'),
  };

  // Perbandingan bulan (AmountChangeLine).
  String changeUp(String amount, String percent) =>
      tr('Naik $amount ($percent)', 'Up $amount ($percent)');
  String changeDown(String amount, String percent) =>
      tr('Turun $amount ($percent)', 'Down $amount ($percent)');
  String changeSame(String percent) => tr('Sama ($percent)', 'Same ($percent)');
  String get noExpenses => tr('Tidak ada pengeluaran', 'No expenses');

  // Status budget (BudgetStatusLine).
  String budgetSafe(String percent, String remaining) => tr(
    'Terpakai $percent · sisa $remaining',
    '$percent used · $remaining left',
  );
  String budgetWarning(String percent, String remaining) => tr(
    'Hampir habis: terpakai $percent · sisa $remaining',
    'Almost used up: $percent used · $remaining left',
  );
  String budgetExceeded(String amount) =>
      tr('Melebihi budget $amount', 'Over budget by $amount');

  // Jumlah transaksi.
  String transactionCount(int n) =>
      count(n, 'transaksi', 'transaction', 'transactions');
}
