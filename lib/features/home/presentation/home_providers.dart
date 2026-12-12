import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../core/providers/selected_month_provider.dart';
import '../../budget/data/budget_repository_provider.dart';
import '../../budget/domain/budget.dart';
import '../../transactions/data/transaction_repository_provider.dart';
import '../../transactions/domain/monthly_summary.dart';
import '../../transactions/domain/transaction.dart';

part 'home_providers.g.dart';

/// Ringkasan pemasukan & pengeluaran bulan yang dipilih.
@riverpod
Stream<MonthlySummary> monthlySummary(Ref ref) {
  final month = ref.watch(selectedMonthProvider);
  return ref.watch(transactionRepositoryProvider).watchSummary(month);
}

/// Ringkasan bulan sebelum bulan yang dipilih (untuk kartu rekap).
@riverpod
Stream<MonthlySummary> previousMonthSummary(Ref ref) {
  final month = ref.watch(selectedMonthProvider);
  return ref.watch(transactionRepositoryProvider).watchSummary(month.previous);
}

/// Budget bulan yang dipilih, untuk kartu ringkas di Beranda.
@riverpod
Stream<MonthlyBudget> homeBudget(Ref ref) {
  final month = ref.watch(selectedMonthProvider);
  return ref.watch(budgetRepositoryProvider).watchMonthlyBudget(month);
}

/// Jumlah transaksi terakhir yang tampil di Beranda.
const recentTransactionLimit = 3;

/// Transaksi terbaru (semua bulan).
@riverpod
Stream<List<TransactionDetails>> recentTransactions(Ref ref) {
  return ref
      .watch(transactionRepositoryProvider)
      .watchRecent(recentTransactionLimit);
}
