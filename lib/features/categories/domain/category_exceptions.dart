/// Error yang bisa dilempar oleh `CategoryRepository`.
sealed class CategoryException implements Exception {
  const CategoryException();
}

/// Sudah ada kategori aktif berjenis sama dengan nama yang sama
/// (tidak peka huruf besar/kecil).
final class CategoryNameTakenException extends CategoryException {
  const CategoryNameTakenException(this.name);
  final String name;

  @override
  String toString() => 'CategoryNameTakenException($name)';
}

/// Kategori terakhir dari suatu jenis tidak boleh dihapus, agar transaksi
/// jenis itu tetap bisa dicatat.
final class LastCategoryException extends CategoryException {
  const LastCategoryException();

  @override
  String toString() => 'LastCategoryException()';
}

final class CategoryNotFoundException extends CategoryException {
  const CategoryNotFoundException(this.id);
  final String id;

  @override
  String toString() => 'CategoryNotFoundException($id)';
}
