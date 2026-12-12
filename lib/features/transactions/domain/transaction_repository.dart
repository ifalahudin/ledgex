import '../../../core/utils/month_range.dart';
import 'monthly_summary.dart';
import 'transaction.dart';

abstract interface class TransactionRepository {
  /// Transaksi aktif dalam [month], terbaru di atas.
  Stream<List<TransactionDetails>> watchTransactions(MonthRange month);

  /// [limit] transaksi aktif terbaru (semua bulan).
  Stream<List<TransactionDetails>> watchRecent(int limit);

  /// Semua transaksi aktif, urut kronologis (terlama dulu). Untuk export.
  Future<List<TransactionDetails>> allTransactions();

  /// Satu transaksi aktif; `null` jika tidak ada / sudah dihapus.
  Stream<TransactionDetails?> watchTransaction(String id);

  Stream<MonthlySummary> watchSummary(MonthRange month);

  /// Throws [InvalidTransactionException] jika draft tidak valid, termasuk
  /// akun/kategori yang sudah dihapus atau jenis kategori yang tidak cocok.
  Future<String> createTransaction(TransactionDraft draft);

  /// Throws [InvalidTransactionException] atau
  /// [TransactionNotFoundException]. Kategori yang sudah dihapus tetap
  /// boleh dipakai jika itu kategori lama transaksi ini.
  Future<void> updateTransaction(String id, TransactionDraft draft);

  /// Soft delete.
  Future<void> deleteTransaction(String id);

  /// Membatalkan [deleteTransaction].
  Future<void> restoreTransaction(String id);
}
