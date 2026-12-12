// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'selected_month_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Bulan yang sedang dilihat. Dipakai bersama oleh Beranda dan Transaksi,
/// jadi mengganti bulan di satu tab ikut mengganti tab lainnya.

@ProviderFor(SelectedMonth)
final selectedMonthProvider = SelectedMonthProvider._();

/// Bulan yang sedang dilihat. Dipakai bersama oleh Beranda dan Transaksi,
/// jadi mengganti bulan di satu tab ikut mengganti tab lainnya.
final class SelectedMonthProvider
    extends $NotifierProvider<SelectedMonth, MonthRange> {
  /// Bulan yang sedang dilihat. Dipakai bersama oleh Beranda dan Transaksi,
  /// jadi mengganti bulan di satu tab ikut mengganti tab lainnya.
  SelectedMonthProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'selectedMonthProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$selectedMonthHash();

  @$internal
  @override
  SelectedMonth create() => SelectedMonth();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(MonthRange value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<MonthRange>(value),
    );
  }
}

String _$selectedMonthHash() => r'4243d4aa9f11dd06396ba7fde55fdd76d43fe32f';

/// Bulan yang sedang dilihat. Dipakai bersama oleh Beranda dan Transaksi,
/// jadi mengganti bulan di satu tab ikut mengganti tab lainnya.

abstract class _$SelectedMonth extends $Notifier<MonthRange> {
  MonthRange build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<MonthRange, MonthRange>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<MonthRange, MonthRange>,
              MonthRange,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
