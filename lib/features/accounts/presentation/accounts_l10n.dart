import '../../../core/l10n/app_l10n.dart';
import '../domain/account_exceptions.dart';

/// Teks fitur Akun.
extension AccountsL10n on AppL10n {
  String get accountsTitle => tr('Akun', 'Accounts');
  String get accountsLoadError =>
      tr('Gagal memuat daftar akun', 'Failed to load accounts');
  String get accountListHeader => tr('Daftar Akun', 'Your Accounts');
  String get noAccounts => tr('Belum ada akun', 'No accounts yet');
  String get totalBalance => tr('Total Saldo', 'Total Balance');
  String accountCount(int n) => count(n, 'akun', 'account', 'accounts');

  String get addAccountTitle => tr('Tambah Akun', 'Add Account');
  String get editAccountTitle => tr('Edit Akun', 'Edit Account');
  String get deleteAccountTooltip => tr('Hapus akun', 'Delete account');
  String get accountNotFound => tr('Akun tidak ditemukan', 'Account not found');
  String get accountLoadError =>
      tr('Gagal memuat akun', 'Failed to load account');

  String get accountNameLabel => tr('Nama akun', 'Account name');
  String get accountNameHint =>
      tr('Contoh: BCA, GoPay, Dompet', 'E.g. BCA, GoPay, Wallet');
  String get accountNameRequired =>
      tr('Nama akun wajib diisi', 'Account name is required');
  String get accountTypeLabel => tr('Jenis akun', 'Account type');
  String get initialBalanceLabel => tr('Saldo awal', 'Initial balance');
  String get initialBalanceHelper => tr(
    'Awali dengan tanda minus (-) jika saldo berupa utang',
    'Start with a minus sign (-) if the balance is a debt',
  );

  String get accountHasNoTransactions => tr(
    'Akun ini belum memiliki transaksi.',
    'This account has no transactions yet.',
  );
  String accountDeleteCascade(int n) => tr(
    '$n transaksi yang terkait dengan akun ini (termasuk transfer) juga '
        'akan ikut dihapus.',
    '${count(n, '', 'transaction', 'transactions')} linked to this account '
        '(including transfers) will also be deleted.',
  );
  String accountDeleted(String name) =>
      tr('Akun "$name" dihapus', 'Account "$name" deleted');

  /// Pesan error untuk ditampilkan ke user.
  String accountError(Object error) => switch (error) {
    AccountNameTakenException() => tr(
      'Nama akun sudah dipakai',
      'Account name is already in use',
    ),
    LastAccountException() => tr(
      'Minimal harus ada satu akun, akun ini tidak bisa dihapus',
      'You need at least one account, so this one cannot be deleted',
    ),
    AccountNotFoundException() => accountNotFound,
    _ => tr(
      'Terjadi kesalahan, silakan coba lagi',
      'Something went wrong, please try again',
    ),
  };
}
