/// Error dari operasi budget.
sealed class BudgetException implements Exception {
  const BudgetException();
}

enum BudgetInvalidReason {
  /// Nominal harus > 0.
  nonPositiveAmount,

  /// Kategori tidak ada, sudah dihapus, atau bukan kategori pengeluaran.
  categoryUnavailable,
}

final class InvalidBudgetException extends BudgetException {
  const InvalidBudgetException(this.reason);

  final BudgetInvalidReason reason;

  @override
  String toString() => 'InvalidBudgetException($reason)';
}

/// Sudah ada budget aktif untuk bulan & kategori (atau total) yang sama.
final class BudgetAlreadySetException extends BudgetException {
  const BudgetAlreadySetException();

  @override
  String toString() => 'BudgetAlreadySetException()';
}

final class BudgetNotFoundException extends BudgetException {
  const BudgetNotFoundException(this.id);

  final String id;

  @override
  String toString() => 'BudgetNotFoundException($id)';
}
