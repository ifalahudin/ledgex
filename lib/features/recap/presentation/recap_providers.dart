import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../core/providers/selected_month_provider.dart';
import '../../../core/utils/month_range.dart';
import '../../transactions/data/transaction_repository_provider.dart';
import '../../transactions/domain/monthly_summary.dart';
import '../domain/expense_recap.dart';

part 'recap_providers.g.dart';

@riverpod
Stream<MonthlySummary> recapMonthSummary(Ref ref, MonthRange month) {
  return ref.watch(transactionRepositoryProvider).watchSummary(month);
}

/// Rekap bulan terpilih vs bulan sebelumnya. Ikut berubah saat transaksi
/// di salah satu bulan berubah.
@riverpod
AsyncValue<ExpenseRecap> expenseRecap(Ref ref) {
  final month = ref.watch(selectedMonthProvider);
  final current = ref.watch(recapMonthSummaryProvider(month));
  final previous = ref.watch(recapMonthSummaryProvider(month.previous));

  if ((current.value, previous.value) case (final c?, final p?)) {
    return AsyncData(ExpenseRecap.fromSummaries(current: c, previous: p));
  }
  for (final v in [current, previous]) {
    if (v case AsyncError(:final error, :final stackTrace)) {
      return AsyncError(error, stackTrace);
    }
  }
  return const AsyncLoading();
}
