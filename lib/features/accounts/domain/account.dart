import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../core/domain/finance_enums.dart';

part 'account.freezed.dart';

/// Akun aktif beserta saldo terkini.
///
/// [balance] dihitung dari `initialBalance + Σ transaksi`, tidak disimpan.
@freezed
abstract class Account with _$Account {
  const factory Account({
    required String id,
    required String name,
    required AccountType type,
    required int initialBalance,
    required int balance,
  }) = _Account;
}

/// Data yang diisi user saat membuat / mengubah akun.
@freezed
abstract class AccountDraft with _$AccountDraft {
  const factory AccountDraft({
    required String name,
    required AccountType type,
    @Default(0) int initialBalance,
  }) = _AccountDraft;
}

extension AccountListX on Iterable<Account> {
  /// Jumlah saldo seluruh akun.
  int get totalBalance => fold(0, (sum, a) => sum + a.balance);
}
