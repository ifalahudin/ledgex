/// Error yang bisa dilempar oleh `AccountRepository`.
sealed class AccountException implements Exception {
  const AccountException();
}

/// Sudah ada akun aktif dengan nama yang sama (tidak peka huruf besar/kecil).
final class AccountNameTakenException extends AccountException {
  const AccountNameTakenException(this.name);
  final String name;

  @override
  String toString() => 'AccountNameTakenException($name)';
}

/// Akun terakhir tidak boleh dihapus; minimal harus ada satu akun aktif.
final class LastAccountException extends AccountException {
  const LastAccountException();

  @override
  String toString() => 'LastAccountException()';
}

final class AccountNotFoundException extends AccountException {
  const AccountNotFoundException(this.id);
  final String id;

  @override
  String toString() => 'AccountNotFoundException($id)';
}
