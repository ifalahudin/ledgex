// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'recap_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(recapMonthSummary)
final recapMonthSummaryProvider = RecapMonthSummaryFamily._();

final class RecapMonthSummaryProvider
    extends
        $FunctionalProvider<
          AsyncValue<MonthlySummary>,
          MonthlySummary,
          Stream<MonthlySummary>
        >
    with $FutureModifier<MonthlySummary>, $StreamProvider<MonthlySummary> {
  RecapMonthSummaryProvider._({
    required RecapMonthSummaryFamily super.from,
    required MonthRange super.argument,
  }) : super(
         retry: null,
         name: r'recapMonthSummaryProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$recapMonthSummaryHash();

  @override
  String toString() {
    return r'recapMonthSummaryProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $StreamProviderElement<MonthlySummary> $createElement(
    $ProviderPointer pointer,
  ) => $StreamProviderElement(pointer);

  @override
  Stream<MonthlySummary> create(Ref ref) {
    final argument = this.argument as MonthRange;
    return recapMonthSummary(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is RecapMonthSummaryProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$recapMonthSummaryHash() => r'455521825d5c0c514644cc2f814099f792910398';

final class RecapMonthSummaryFamily extends $Family
    with $FunctionalFamilyOverride<Stream<MonthlySummary>, MonthRange> {
  RecapMonthSummaryFamily._()
    : super(
        retry: null,
        name: r'recapMonthSummaryProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  RecapMonthSummaryProvider call(MonthRange month) =>
      RecapMonthSummaryProvider._(argument: month, from: this);

  @override
  String toString() => r'recapMonthSummaryProvider';
}

/// Rekap bulan terpilih vs bulan sebelumnya. Ikut berubah saat transaksi
/// di salah satu bulan berubah.

@ProviderFor(expenseRecap)
final expenseRecapProvider = ExpenseRecapProvider._();

/// Rekap bulan terpilih vs bulan sebelumnya. Ikut berubah saat transaksi
/// di salah satu bulan berubah.

final class ExpenseRecapProvider
    extends
        $FunctionalProvider<
          AsyncValue<ExpenseRecap>,
          AsyncValue<ExpenseRecap>,
          AsyncValue<ExpenseRecap>
        >
    with $Provider<AsyncValue<ExpenseRecap>> {
  /// Rekap bulan terpilih vs bulan sebelumnya. Ikut berubah saat transaksi
  /// di salah satu bulan berubah.
  ExpenseRecapProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'expenseRecapProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$expenseRecapHash();

  @$internal
  @override
  $ProviderElement<AsyncValue<ExpenseRecap>> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  AsyncValue<ExpenseRecap> create(Ref ref) {
    return expenseRecap(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AsyncValue<ExpenseRecap> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AsyncValue<ExpenseRecap>>(value),
    );
  }
}

String _$expenseRecapHash() => r'077403982e63329e67ada6a835df5e6368216bf3';
