/// Error yang bisa dilempar oleh `TransactionRepository`.
sealed class TransactionException implements Exception {
  const TransactionException();
}

enum TransactionInvalidReason {
  nonPositiveAmount,
  missingCategory,
  missingDestination,
  sameAccount,

  /// Akun tidak ada atau sudah dihapus.
  accountUnavailable,

  /// Kategori tidak ada, sudah dihapus, atau jenisnya tidak cocok.
  categoryUnavailable,
}

final class InvalidTransactionException extends TransactionException {
  const InvalidTransactionException(this.reason);
  final TransactionInvalidReason reason;

  @override
  String toString() => 'InvalidTransactionException(${reason.name})';
}

final class TransactionNotFoundException extends TransactionException {
  const TransactionNotFoundException(this.id);
  final String id;

  @override
  String toString() => 'TransactionNotFoundException($id)';
}
