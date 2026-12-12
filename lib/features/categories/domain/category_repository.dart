import '../../../core/domain/finance_enums.dart';
import 'category.dart';

abstract interface class CategoryRepository {
  /// Kategori aktif suatu jenis, urut berdasarkan `sortOrder` lalu nama.
  Stream<List<Category>> watchCategories(CategoryType type);

  /// Membuat kategori di urutan paling bawah jenisnya; mengembalikan id.
  ///
  /// Throws [CategoryNameTakenException] atau [ArgumentError] (nama kosong).
  Future<String> createCategory(CategoryDraft draft);

  /// Mengubah nama dan ikon. **Jenis kategori tidak bisa diubah**, karena
  /// transaksi lama harus tetap cocok dengan jenis kategorinya;
  /// `draft.type` diabaikan.
  ///
  /// Throws [CategoryNameTakenException] atau [CategoryNotFoundException].
  Future<void> updateCategory(String id, CategoryDraft draft);

  /// Jumlah transaksi aktif yang memakai kategori ini.
  Future<int> countTransactions(String categoryId);

  /// Soft delete kategori. Transaksi lama **tidak** ikut dihapus dan tetap
  /// menampilkan kategori ini.
  ///
  /// Throws [LastCategoryException] jika ini kategori aktif terakhir
  /// dari jenisnya.
  Future<void> deleteCategory(String id);

  /// Membatalkan [deleteCategory].
  ///
  /// Throws [CategoryNameTakenException] jika namanya sudah dipakai lagi.
  Future<void> restoreCategory(String id);
}
