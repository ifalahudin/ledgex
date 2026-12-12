import '../../../core/utils/month_range.dart';
import 'budget.dart';

/// Akses data budget bulanan.
abstract interface class BudgetRepository {
  /// Budget aktif bulan [month] beserta pemakaiannya. Budget kategori
  /// diurutkan mengikuti urutan kategori.
  Stream<MonthlyBudget> watchMonthlyBudget(MonthRange month);

  /// Satu budget aktif; `null` jika tidak ada / sudah dihapus.
  Stream<Budget?> watchBudget(String id);

  /// Jumlah budget aktif di bulan [month].
  Stream<int> watchBudgetCount(MonthRange month);

  /// Throws [BudgetAlreadySetException] jika periode itu sudah punya
  /// budget, atau [InvalidBudgetException].
  Future<String> createBudget(BudgetDraft draft);

  Future<void> updateBudget(String id, int amount);

  /// Soft delete.
  Future<void> deleteBudget(String id);

  /// Membatalkan [deleteBudget]. Throws [BudgetAlreadySetException] jika
  /// periode itu sudah diisi budget lain sejak dihapus.
  Future<void> restoreBudget(String id);

  /// Menyalin budget bulan sebelumnya ke [month]. Budget yang periodenya
  /// sudah terisi, atau kategorinya sudah dihapus, dilewati.
  /// Mengembalikan jumlah budget yang disalin.
  Future<int> copyFromPreviousMonth(MonthRange month);
}
