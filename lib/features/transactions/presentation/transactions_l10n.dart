import '../../../core/l10n/app_l10n.dart';
import '../domain/transaction_exceptions.dart';

/// Teks fitur Transaksi.
extension TransactionsL10n on AppL10n {
  String get transactionsTitle => tr('Transaksi', 'Transactions');
  String get noTransactionsThisMonth =>
      tr('Belum ada transaksi di bulan ini', 'No transactions this month yet');
  String get transactionsLoadError =>
      tr('Gagal memuat transaksi', 'Failed to load transactions');

  String get addTransactionTitle => tr('Tambah Transaksi', 'Add Transaction');
  String get editTransactionTitle => tr('Edit Transaksi', 'Edit Transaction');
  String get deleteTransactionTooltip =>
      tr('Hapus transaksi', 'Delete transaction');
  String get transactionNotFound =>
      tr('Transaksi tidak ditemukan', 'Transaction not found');
  String get transactionFallbackName => tr('Transaksi', 'Transaction');
  String get transactionDeleteMessage => tr(
    'Transaksi ini akan dihapus dan saldo akun ikut menyesuaikan.',
    'This transaction will be deleted and account balances will adjust.',
  );
  String get transactionDeleted =>
      tr('Transaksi dihapus', 'Transaction deleted');

  String get amountRequired => tr('Nominal wajib diisi', 'Amount is required');
  String get categoryLabel => tr('Kategori', 'Category');
  String get pickCategoryFirst =>
      tr('Pilih kategori dulu', 'Choose a category first');
  String get fromAccountLabel => tr('Dari akun', 'From account');
  String get accountLabel => tr('Akun', 'Account');
  String get pickAccount => tr('Pilih akun', 'Choose an account');
  String get toAccountLabel => tr('Ke akun', 'To account');
  String get pickDestination =>
      tr('Pilih akun tujuan', 'Choose a destination account');
  String get transferNeedsTwoAccounts => tr(
    'Tambahkan minimal 2 akun untuk mencatat transfer.',
    'Add at least 2 accounts to record a transfer.',
  );
  String get dateLabel => tr('Tanggal', 'Date');

  /// Pesan error untuk ditampilkan ke user.
  String transactionError(Object error) => switch (error) {
    InvalidTransactionException(:final reason) => switch (reason) {
      TransactionInvalidReason.nonPositiveAmount => tr(
        'Nominal harus lebih dari Rp0',
        'Amount must be more than Rp0',
      ),
      TransactionInvalidReason.missingCategory => pickCategoryFirst,
      TransactionInvalidReason.missingDestination => pickDestination,
      TransactionInvalidReason.sameAccount => tr(
        'Akun asal dan tujuan tidak boleh sama',
        'Source and destination accounts must be different',
      ),
      TransactionInvalidReason.accountUnavailable => tr(
        'Akun sudah dihapus, pilih akun lain',
        'The account was deleted, choose another one',
      ),
      TransactionInvalidReason.categoryUnavailable => tr(
        'Kategori sudah dihapus atau tidak cocok, pilih kategori lain',
        'The category was deleted or does not match, choose another one',
      ),
    },
    TransactionNotFoundException() => transactionNotFound,
    _ => tr(
      'Terjadi kesalahan, silakan coba lagi',
      'Something went wrong, please try again',
    ),
  };
}
