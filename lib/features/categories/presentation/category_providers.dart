import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../core/domain/finance_enums.dart';
import '../data/category_repository_provider.dart';
import '../domain/category.dart';
import '../domain/category_exceptions.dart';
import '../domain/category_repository.dart';

part 'category_providers.g.dart';

@riverpod
Stream<List<Category>> categories(Ref ref, CategoryType type) {
  return ref.watch(categoryRepositoryProvider).watchCategories(type);
}

/// Jenis kategori yang sedang ditampilkan di tab Kategori. Juga dipakai
/// tombol "Tambah Kategori" agar kategori baru langsung berjenis sama.
@Riverpod(keepAlive: true)
class SelectedCategoryType extends _$SelectedCategoryType {
  @override
  CategoryType build() => CategoryType.expense;

  void select(CategoryType type) => state = type;
}

/// Satu kategori aktif berdasarkan id; `null` jika tidak ada / dihapus.
@riverpod
Future<Category?> category(Ref ref, String id) async {
  for (final type in CategoryType.values) {
    final list = await ref.watch(categoriesProvider(type).future);
    final found = list.where((c) => c.id == id).firstOrNull;
    if (found != null) return found;
  }
  return null;
}

/// Controller untuk aksi simpan & hapus kategori.
@riverpod
class CategoryEditor extends _$CategoryEditor {
  @override
  FutureOr<void> build() {}

  CategoryRepository get _repo => ref.read(categoryRepositoryProvider);

  /// Membuat kategori baru jika [id] null, atau mengubah kategori [id].
  Future<bool> save({String? id, required CategoryDraft draft}) async {
    state = const AsyncLoading();
    final result = await AsyncValue.guard<void>(() async {
      if (id == null) {
        await _repo.createCategory(draft);
      } else {
        await _repo.updateCategory(id, draft);
      }
    });
    if (ref.mounted) state = result;
    return !result.hasError;
  }

  Future<int> countTransactions(String id) => _repo.countTransactions(id);

  Future<bool> delete(String id) async {
    state = const AsyncLoading();
    final result = await AsyncValue.guard<void>(() => _repo.deleteCategory(id));
    if (ref.mounted) state = result;
    return !result.hasError;
  }

  void clearError() {
    if (state.hasError) state = const AsyncData(null);
  }
}

/// Pesan error untuk ditampilkan ke user.
String categoryErrorMessage(Object error) => switch (error) {
  CategoryNameTakenException() => 'Nama kategori sudah dipakai',
  LastCategoryException() => 'Minimal harus ada satu kategori untuk jenis ini, kategori tidak bisa dihapus',
  CategoryNotFoundException() => 'Kategori tidak ditemukan',
  _ => 'Terjadi kesalahan, silakan coba lagi',
};
