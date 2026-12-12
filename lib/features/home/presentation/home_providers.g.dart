// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'home_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Ringkasan pemasukan & pengeluaran bulan yang dipilih.

@ProviderFor(monthlySummary)
final monthlySummaryProvider = MonthlySummaryProvider._();

/// Ringkasan pemasukan & pengeluaran bulan yang dipilih.

final class MonthlySummaryProvider
    extends
        $FunctionalProvider<
          AsyncValue<MonthlySummary>,
          MonthlySummary,
          Stream<MonthlySummary>
        >
    with $FutureModifier<MonthlySummary>, $StreamProvider<MonthlySummary> {
  /// Ringkasan pemasukan & pengeluaran bulan yang dipilih.
  MonthlySummaryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'monthlySummaryProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$monthlySummaryHash();

  @$internal
  @override
  $StreamProviderElement<MonthlySummary> $createElement(
    $ProviderPointer pointer,
  ) => $StreamProviderElement(pointer);

  @override
  Stream<MonthlySummary> create(Ref ref) {
    return monthlySummary(ref);
  }
}

String _$monthlySummaryHash() => r'4b5521a766b013752b822a62542c324525f7dcaf';

/// Ringkasan bulan sebelum bulan yang dipilih (untuk kartu rekap).

@ProviderFor(previousMonthSummary)
final previousMonthSummaryProvider = PreviousMonthSummaryProvider._();

/// Ringkasan bulan sebelum bulan yang dipilih (untuk kartu rekap).

final class PreviousMonthSummaryProvider
    extends
        $FunctionalProvider<
          AsyncValue<MonthlySummary>,
          MonthlySummary,
          Stream<MonthlySummary>
        >
    with $FutureModifier<MonthlySummary>, $StreamProvider<MonthlySummary> {
  /// Ringkasan bulan sebelum bulan yang dipilih (untuk kartu rekap).
  PreviousMonthSummaryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'previousMonthSummaryProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$previousMonthSummaryHash();

  @$internal
  @override
  $StreamProviderElement<MonthlySummary> $createElement(
    $ProviderPointer pointer,
  ) => $StreamProviderElement(pointer);

  @override
  Stream<MonthlySummary> create(Ref ref) {
    return previousMonthSummary(ref);
  }
}

String _$previousMonthSummaryHash() =>
    r'd2f5f87c5d6da2b19f27209235c16f9cd516f037';

/// Budget bulan yang dipilih, untuk kartu ringkas di Beranda.

@ProviderFor(homeBudget)
final homeBudgetProvider = HomeBudgetProvider._();

/// Budget bulan yang dipilih, untuk kartu ringkas di Beranda.

final class HomeBudgetProvider
    extends
        $FunctionalProvider<
          AsyncValue<MonthlyBudget>,
          MonthlyBudget,
          Stream<MonthlyBudget>
        >
    with $FutureModifier<MonthlyBudget>, $StreamProvider<MonthlyBudget> {
  /// Budget bulan yang dipilih, untuk kartu ringkas di Beranda.
  HomeBudgetProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'homeBudgetProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$homeBudgetHash();

  @$internal
  @override
  $StreamProviderElement<MonthlyBudget> $createElement(
    $ProviderPointer pointer,
  ) => $StreamProviderElement(pointer);

  @override
  Stream<MonthlyBudget> create(Ref ref) {
    return homeBudget(ref);
  }
}

String _$homeBudgetHash() => r'20284256f1b6562d53ae8ca70e39f3231d5f9e0c';

/// Transaksi terbaru (semua bulan).

@ProviderFor(recentTransactions)
final recentTransactionsProvider = RecentTransactionsProvider._();

/// Transaksi terbaru (semua bulan).

final class RecentTransactionsProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<TransactionDetails>>,
          List<TransactionDetails>,
          Stream<List<TransactionDetails>>
        >
    with
        $FutureModifier<List<TransactionDetails>>,
        $StreamProvider<List<TransactionDetails>> {
  /// Transaksi terbaru (semua bulan).
  RecentTransactionsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'recentTransactionsProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$recentTransactionsHash();

  @$internal
  @override
  $StreamProviderElement<List<TransactionDetails>> $createElement(
    $ProviderPointer pointer,
  ) => $StreamProviderElement(pointer);

  @override
  Stream<List<TransactionDetails>> create(Ref ref) {
    return recentTransactions(ref);
  }
}

String _$recentTransactionsHash() =>
    r'12f60019be4d1bfdb9fccfe03e6d9d1300a1cff7';
