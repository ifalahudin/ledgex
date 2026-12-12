import 'account.dart';

abstract interface class AccountRepository {
  /// Semua akun aktif beserta saldonya; ter-update otomatis saat akun atau
  /// transaksi berubah. Urut berdasarkan waktu dibuat.
  Stream<List<Account>> watchAccounts();

  /// Membuat akun baru dan mengembalikan id-nya.
  ///
  /// Throws [AccountNameTakenException] jika nama sudah dipakai, dan
  /// [ArgumentError] jika nama kosong.
  Future<String> createAccount(AccountDraft draft);

  /// Throws [AccountNameTakenException] atau [AccountNotFoundException].
  Future<void> updateAccount(String id, AccountDraft draft);

  /// Jumlah transaksi aktif yang melibatkan akun ini (termasuk transfer masuk).
  Future<int> countTransactions(String accountId);

  /// Soft delete akun **beserta semua transaksinya** dalam satu DB transaction.
  ///
  /// Mengembalikan token waktu hapus untuk [restoreAccount] (undo).
  /// Throws [LastAccountException] jika ini akun aktif terakhir.
  Future<DateTime> deleteAccount(String id);

  /// Membatalkan [deleteAccount]: memulihkan akun dan transaksi yang dihapus
  /// bersamaan dengannya (dicocokkan lewat [deletedAt]).
  Future<void> restoreAccount(String id, DateTime deletedAt);
}
