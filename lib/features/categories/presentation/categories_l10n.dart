import '../../../core/l10n/app_l10n.dart';
import '../domain/category_exceptions.dart';

/// Teks fitur Kategori.
extension CategoriesL10n on AppL10n {
  String get categoriesTitle => tr('Kategori', 'Categories');
  String get noCategories => tr('Belum ada kategori', 'No categories yet');
  String get categoriesLoadError =>
      tr('Gagal memuat kategori', 'Failed to load categories');
  String get defaultCategory => tr('Bawaan', 'Built-in');

  String get addCategoryTitle => tr('Tambah Kategori', 'Add Category');
  String get editCategoryTitle => tr('Edit Kategori', 'Edit Category');
  String get deleteCategoryTooltip => tr('Hapus kategori', 'Delete category');
  String get categoryNotFound =>
      tr('Kategori tidak ditemukan', 'Category not found');
  String get categoryLoadError =>
      tr('Gagal memuat kategori', 'Failed to load category');

  String get categoryNameLabel => tr('Nama kategori', 'Category name');
  String get categoryNameHint =>
      tr('Contoh: Kopi, Parkir, Freelance', 'E.g. Coffee, Parking, Freelance');
  String get categoryNameRequired =>
      tr('Nama kategori wajib diisi', 'Category name is required');
  String get categoryTypeLabel => tr('Jenis', 'Type');
  String get categoryTypeLocked => tr(
    'Jenis kategori tidak bisa diubah setelah dibuat.',
    'The type cannot be changed after the category is created.',
  );
  String get categoryIconLabel => tr('Ikon', 'Icon');

  String get categoryUnused => tr(
    'Kategori ini belum dipakai di transaksi mana pun.',
    'This category is not used by any transaction yet.',
  );
  String categoryInUse(int n) => tr(
    '$n transaksi memakai kategori ini. Transaksi tersebut tidak ikut '
        'dihapus dan tetap tercatat dengan kategori ini.',
    '${count(n, '', 'transaction uses', 'transactions use')} this category. '
        'They will not be deleted and will keep this category.',
  );
  String categoryDeleted(String name) =>
      tr('Kategori "$name" dihapus', 'Category "$name" deleted');

  /// Pesan error untuk ditampilkan ke user.
  String categoryError(Object error) => switch (error) {
    CategoryNameTakenException() => tr(
      'Nama kategori sudah dipakai',
      'Category name is already in use',
    ),
    LastCategoryException() => tr(
      'Minimal harus ada satu kategori untuk jenis ini, kategori tidak bisa '
          'dihapus',
      'You need at least one category of this type, so this one cannot be '
          'deleted',
    ),
    CategoryNotFoundException() => categoryNotFound,
    _ => tr(
      'Terjadi kesalahan, silakan coba lagi',
      'Something went wrong, please try again',
    ),
  };
}
