import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../core/domain/finance_enums.dart';
import '../../../core/providers/selected_month_provider.dart';
import '../../accounts/data/account_repository_provider.dart';
import '../../accounts/domain/account.dart';
import '../../categories/data/category_repository_provider.dart';
import '../../categories/domain/category.dart';
import '../data/transaction_repository_provider.dart';
import '../domain/transaction.dart';
import '../domain/transaction_exceptions.dart';
import '../domain/transaction_repository.dart';

part 'transaction_providers.g.dart';

/// Transaksi pada bulan yang dipilih (`selectedMonthProvider`).
@riverpod
Stream<List<TransactionDetails>> monthTransactions(Ref ref) {
  final month = ref.watch(selectedMonthProvider);
  return ref.watch(transactionRepositoryProvider).watchTransactions(month);
}

@riverpod
Stream<TransactionDetails?> transaction(Ref ref, String id) {
  return ref.watch(transactionRepositoryProvider).watchTransaction(id);
}

/// Pilihan akun di form transaksi.
@riverpod
Stream<List<Account>> transactionAccountOptions(Ref ref) {
  return ref.watch(accountRepositoryProvider).watchAccounts();
}

/// Pilihan kategori di form transaksi.
@riverpod
Stream<List<Category>> transactionCategoryOptions(Ref ref, CategoryType type) {
  return ref.watch(categoryRepositoryProvider).watchCategories(type);
}

/// Controller untuk aksi simpan & hapus transaksi.
@riverpod
class TransactionEditor extends _$TransactionEditor {
  @override
  FutureOr<void> build() {}

  TransactionRepository get _repo => ref.read(transactionRepositoryProvider);

  /// Membuat transaksi baru jika [id] null, atau mengubah transaksi [id].
  Future<bool> save({String? id, required TransactionDraft draft}) async {
    state = const AsyncLoading();
    final result = await AsyncValue.guard<void>(() async {
      if (id == null) {
        await _repo.createTransaction(draft);
      } else {
        await _repo.updateTransaction(id, draft);
      }
    });
    if (ref.mounted) state = result;
    return !result.hasError;
  }

  Future<bool> delete(String id) async {
    state = const AsyncLoading();
    final result = await AsyncValue.guard<void>(
      () => _repo.deleteTransaction(id),
    );
    if (ref.mounted) state = result;
    return !result.hasError;
  }
}

/// Pesan error untuk ditampilkan ke user.
String transactionErrorMessage(Object error) => switch (error) {
  InvalidTransactionException(:final reason) => switch (reason) {
    TransactionInvalidReason.nonPositiveAmount =>
      'Nominal harus lebih dari Rp0',
    TransactionInvalidReason.missingCategory => 'Pilih kategori dulu',
    TransactionInvalidReason.missingDestination => 'Pilih akun tujuan',
    TransactionInvalidReason.sameAccount =>
      'Akun asal dan tujuan tidak boleh sama',
    TransactionInvalidReason.accountUnavailable =>
      'Akun sudah dihapus, pilih akun lain',
    TransactionInvalidReason.categoryUnavailable =>
      'Kategori sudah dihapus atau tidak cocok, pilih kategori lain',
  },
  TransactionNotFoundException() => 'Transaksi tidak ditemukan',
  _ => 'Terjadi kesalahan, silakan coba lagi',
};
