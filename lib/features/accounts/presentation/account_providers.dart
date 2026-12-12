import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../data/account_repository_provider.dart';
import '../domain/account.dart';
import '../domain/account_exceptions.dart';
import '../domain/account_repository.dart';

part 'account_providers.g.dart';

@riverpod
Stream<List<Account>> accounts(Ref ref) {
  return ref.watch(accountRepositoryProvider).watchAccounts();
}

/// Satu akun berdasarkan id; `null` jika tidak ada / sudah dihapus.
@riverpod
Future<Account?> account(Ref ref, String id) async {
  final accounts = await ref.watch(accountsProvider.future);
  return accounts.where((a) => a.id == id).firstOrNull;
}

/// Controller untuk aksi simpan & hapus akun. State-nya menandai proses
/// yang sedang berjalan (loading) atau error terakhir.
@riverpod
class AccountEditor extends _$AccountEditor {
  @override
  FutureOr<void> build() {}

  AccountRepository get _repo => ref.read(accountRepositoryProvider);

  /// Membuat akun baru jika [id] null, atau mengubah akun [id].
  /// Mengembalikan `true` jika berhasil.
  Future<bool> save({String? id, required AccountDraft draft}) async {
    state = const AsyncLoading();
    final result = await AsyncValue.guard<void>(() async {
      if (id == null) {
        await _repo.createAccount(draft);
      } else {
        await _repo.updateAccount(id, draft);
      }
    });
    if (ref.mounted) state = result;
    return !result.hasError;
  }

  Future<int> countTransactions(String id) => _repo.countTransactions(id);

  /// Mengembalikan token undo, atau `null` jika gagal (lihat `state`).
  Future<DateTime?> delete(String id) async {
    state = const AsyncLoading();
    try {
      final token = await _repo.deleteAccount(id);
      if (ref.mounted) state = const AsyncData(null);
      return token;
    } on Exception catch (e, st) {
      if (ref.mounted) state = AsyncError(e, st);
      return null;
    }
  }

  void clearError() {
    if (state.hasError) state = const AsyncData(null);
  }
}

/// Pesan error untuk ditampilkan ke user.
String accountErrorMessage(Object error) => switch (error) {
  AccountNameTakenException() => 'Nama akun sudah dipakai',
  LastAccountException() =>
    'Minimal harus ada satu akun, akun ini tidak bisa dihapus',
  AccountNotFoundException() => 'Akun tidak ditemukan',
  _ => 'Terjadi kesalahan, silakan coba lagi',
};
