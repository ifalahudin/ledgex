import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../core/domain/finance_enums.dart';
import 'transaction_exceptions.dart';

part 'transaction.freezed.dart';

/// Data yang diisi user saat membuat / mengubah transaksi.
@freezed
abstract class TransactionDraft with _$TransactionDraft {
  const factory TransactionDraft({
    required TransactionType type,
    required int amount,
    required DateTime date,
    required String accountId,

    /// Wajib untuk transfer, harus null untuk pemasukan/pengeluaran.
    String? toAccountId,

    /// Wajib untuk pemasukan/pengeluaran, harus null untuk transfer.
    String? categoryId,
    String? note,
  }) = _TransactionDraft;

  const TransactionDraft._();

  /// Cek aturan struktural (tanpa database). `null` jika valid.
  TransactionInvalidReason? validate() {
    if (amount <= 0) return TransactionInvalidReason.nonPositiveAmount;
    switch (type) {
      case TransactionType.transfer:
        if (toAccountId == null) {
          return TransactionInvalidReason.missingDestination;
        }
        if (toAccountId == accountId) {
          return TransactionInvalidReason.sameAccount;
        }
      case TransactionType.income || TransactionType.expense:
        if (categoryId == null) return TransactionInvalidReason.missingCategory;
    }
    return null;
  }

  /// Draft yang sudah dirapikan: field yang tidak relevan untuk [type]
  /// dikosongkan dan catatan kosong menjadi null.
  TransactionDraft normalized() {
    final trimmed = note?.trim();
    final isTransfer = type == TransactionType.transfer;
    return copyWith(
      toAccountId: isTransfer ? toAccountId : null,
      categoryId: isTransfer ? null : categoryId,
      note: (trimmed == null || trimmed.isEmpty) ? null : trimmed,
    );
  }
}

/// Transaksi aktif beserta nama akun & kategori untuk ditampilkan.
@freezed
abstract class TransactionDetails with _$TransactionDetails {
  const factory TransactionDetails({
    required String id,
    required TransactionType type,
    required int amount,
    required DateTime date,
    required String accountId,
    required String accountName,
    String? toAccountId,
    String? toAccountName,
    String? categoryId,
    String? categoryName,
    String? categoryIcon,
    String? note,
  }) = _TransactionDetails;

  const TransactionDetails._();

  /// Pengaruh ke selisih pemasukan − pengeluaran: + untuk pemasukan,
  /// − untuk pengeluaran, 0 untuk transfer (hanya pindah antar akun).
  int get netAmount => switch (type) {
    TransactionType.income => amount,
    TransactionType.expense => -amount,
    TransactionType.transfer => 0,
  };

  TransactionDraft toDraft() => TransactionDraft(
    type: type,
    amount: amount,
    date: date,
    accountId: accountId,
    toAccountId: toAccountId,
    categoryId: categoryId,
    note: note,
  );
}

/// Transaksi dalam satu hari, untuk daftar yang dikelompokkan per tanggal.
@freezed
abstract class TransactionDay with _$TransactionDay {
  const factory TransactionDay({
    /// Tanggal (pukul 00:00 lokal).
    required DateTime date,
    required List<TransactionDetails> items,
  }) = _TransactionDay;

  const TransactionDay._();

  /// Selisih pemasukan − pengeluaran pada hari itu.
  int get net => items.fold(0, (sum, t) => sum + t.netAmount);
}

/// Mengelompokkan transaksi per hari. Urutan hari dan urutan item di dalam
/// hari mengikuti urutan input (diasumsikan sudah terbaru → terlama).
List<TransactionDay> groupByDay(Iterable<TransactionDetails> transactions) {
  final days = <DateTime, List<TransactionDetails>>{};
  for (final t in transactions) {
    final local = t.date.toLocal();
    final day = DateTime(local.year, local.month, local.day);
    (days[day] ??= []).add(t);
  }
  return [
    for (final MapEntry(:key, :value) in days.entries)
      TransactionDay(date: key, items: value),
  ];
}
