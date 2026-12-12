import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../core/domain/finance_enums.dart';
import '../../../core/providers/selected_month_provider.dart';
import '../../../core/utils/month_range.dart';
import '../../categories/data/category_repository_provider.dart';
import '../../categories/domain/category.dart';
import '../data/budget_repository_provider.dart';
import '../domain/budget.dart';
import '../domain/budget_exceptions.dart';
import '../domain/budget_repository.dart';

part 'budget_providers.g.dart';

/// Budget bulan yang dipilih (bulan dipakai bersama Beranda & Transaksi).
@riverpod
Stream<MonthlyBudget> monthlyBudget(Ref ref) {
  final month = ref.watch(selectedMonthProvider);
  return ref.watch(budgetRepositoryProvider).watchMonthlyBudget(month);
}

/// Jumlah budget di bulan sebelum bulan terpilih (untuk tombol salin).
@riverpod
Stream<int> previousMonthBudgetCount(Ref ref) {
  final month = ref.watch(selectedMonthProvider);
  return ref.watch(budgetRepositoryProvider).watchBudgetCount(month.previous);
}

@riverpod
Stream<Budget?> budget(Ref ref, String id) {
  return ref.watch(budgetRepositoryProvider).watchBudget(id);
}

/// Kategori pengeluaran aktif, untuk pilihan budget per kategori.
@riverpod
Stream<List<Category>> budgetCategoryOptions(Ref ref) {
  return ref
      .watch(categoryRepositoryProvider)
      .watchCategories(CategoryType.expense);
}

/// Controller untuk aksi simpan, hapus, dan salin budget.
@riverpod
class BudgetEditor extends _$BudgetEditor {
  @override
  FutureOr<void> build() {}

  BudgetRepository get _repo => ref.read(budgetRepositoryProvider);

  Future<bool> create(BudgetDraft draft) =>
      _run(() => _repo.createBudget(draft));

  Future<bool> updateAmount(String id, int amount) =>
      _run(() => _repo.updateBudget(id, amount));

  Future<bool> delete(String id) => _run(() => _repo.deleteBudget(id));

  /// Mengembalikan jumlah budget yang disalin, atau `null` jika gagal.
  Future<int?> copyFromPreviousMonth(MonthRange month) async {
    var copied = 0;
    final ok = await _run(
      () async => copied = await _repo.copyFromPreviousMonth(month),
    );
    return ok ? copied : null;
  }

  Future<bool> _run(Future<void> Function() action) async {
    state = const AsyncLoading();
    final result = await AsyncValue.guard<void>(action);
    if (ref.mounted) state = result;
    return !result.hasError;
  }
}

/// Pesan error untuk ditampilkan ke user.
String budgetErrorMessage(Object error) => switch (error) {
  InvalidBudgetException(:final reason) => switch (reason) {
    BudgetInvalidReason.nonPositiveAmount => 'Nominal harus lebih dari Rp0',
    BudgetInvalidReason.categoryUnavailable =>
      'Kategori sudah dihapus atau bukan kategori pengeluaran',
  },
  BudgetAlreadySetException() => 'Budget untuk periode ini sudah ada',
  BudgetNotFoundException() => 'Budget tidak ditemukan',
  _ => 'Terjadi kesalahan, silakan coba lagi',
};
