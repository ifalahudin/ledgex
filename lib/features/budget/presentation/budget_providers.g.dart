// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'budget_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Budget bulan yang dipilih (bulan dipakai bersama Beranda & Transaksi).

@ProviderFor(monthlyBudget)
final monthlyBudgetProvider = MonthlyBudgetProvider._();

/// Budget bulan yang dipilih (bulan dipakai bersama Beranda & Transaksi).

final class MonthlyBudgetProvider
    extends
        $FunctionalProvider<
          AsyncValue<MonthlyBudget>,
          MonthlyBudget,
          Stream<MonthlyBudget>
        >
    with $FutureModifier<MonthlyBudget>, $StreamProvider<MonthlyBudget> {
  /// Budget bulan yang dipilih (bulan dipakai bersama Beranda & Transaksi).
  MonthlyBudgetProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'monthlyBudgetProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$monthlyBudgetHash();

  @$internal
  @override
  $StreamProviderElement<MonthlyBudget> $createElement(
    $ProviderPointer pointer,
  ) => $StreamProviderElement(pointer);

  @override
  Stream<MonthlyBudget> create(Ref ref) {
    return monthlyBudget(ref);
  }
}

String _$monthlyBudgetHash() => r'c5710897641b6a7b9d1a42a59056799527ffe41e';

/// Jumlah budget di bulan sebelum bulan terpilih (untuk tombol salin).

@ProviderFor(previousMonthBudgetCount)
final previousMonthBudgetCountProvider = PreviousMonthBudgetCountProvider._();

/// Jumlah budget di bulan sebelum bulan terpilih (untuk tombol salin).

final class PreviousMonthBudgetCountProvider
    extends $FunctionalProvider<AsyncValue<int>, int, Stream<int>>
    with $FutureModifier<int>, $StreamProvider<int> {
  /// Jumlah budget di bulan sebelum bulan terpilih (untuk tombol salin).
  PreviousMonthBudgetCountProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'previousMonthBudgetCountProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$previousMonthBudgetCountHash();

  @$internal
  @override
  $StreamProviderElement<int> $createElement($ProviderPointer pointer) =>
      $StreamProviderElement(pointer);

  @override
  Stream<int> create(Ref ref) {
    return previousMonthBudgetCount(ref);
  }
}

String _$previousMonthBudgetCountHash() =>
    r'53dab7abce3df1a0843e069141e80ba53ae072bd';

@ProviderFor(budget)
final budgetProvider = BudgetFamily._();

final class BudgetProvider
    extends $FunctionalProvider<AsyncValue<Budget?>, Budget?, Stream<Budget?>>
    with $FutureModifier<Budget?>, $StreamProvider<Budget?> {
  BudgetProvider._({
    required BudgetFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'budgetProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$budgetHash();

  @override
  String toString() {
    return r'budgetProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $StreamProviderElement<Budget?> $createElement($ProviderPointer pointer) =>
      $StreamProviderElement(pointer);

  @override
  Stream<Budget?> create(Ref ref) {
    final argument = this.argument as String;
    return budget(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is BudgetProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$budgetHash() => r'3637886f5743264d035c2a9df07576409250b711';

final class BudgetFamily extends $Family
    with $FunctionalFamilyOverride<Stream<Budget?>, String> {
  BudgetFamily._()
    : super(
        retry: null,
        name: r'budgetProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  BudgetProvider call(String id) => BudgetProvider._(argument: id, from: this);

  @override
  String toString() => r'budgetProvider';
}

/// Kategori pengeluaran aktif, untuk pilihan budget per kategori.

@ProviderFor(budgetCategoryOptions)
final budgetCategoryOptionsProvider = BudgetCategoryOptionsProvider._();

/// Kategori pengeluaran aktif, untuk pilihan budget per kategori.

final class BudgetCategoryOptionsProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<Category>>,
          List<Category>,
          Stream<List<Category>>
        >
    with $FutureModifier<List<Category>>, $StreamProvider<List<Category>> {
  /// Kategori pengeluaran aktif, untuk pilihan budget per kategori.
  BudgetCategoryOptionsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'budgetCategoryOptionsProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$budgetCategoryOptionsHash();

  @$internal
  @override
  $StreamProviderElement<List<Category>> $createElement(
    $ProviderPointer pointer,
  ) => $StreamProviderElement(pointer);

  @override
  Stream<List<Category>> create(Ref ref) {
    return budgetCategoryOptions(ref);
  }
}

String _$budgetCategoryOptionsHash() =>
    r'8c9ade22ad1a181e344505f947b8445ef8181cbf';

/// Controller untuk aksi simpan, hapus, dan salin budget.

@ProviderFor(BudgetEditor)
final budgetEditorProvider = BudgetEditorProvider._();

/// Controller untuk aksi simpan, hapus, dan salin budget.
final class BudgetEditorProvider
    extends $AsyncNotifierProvider<BudgetEditor, void> {
  /// Controller untuk aksi simpan, hapus, dan salin budget.
  BudgetEditorProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'budgetEditorProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$budgetEditorHash();

  @$internal
  @override
  BudgetEditor create() => BudgetEditor();
}

String _$budgetEditorHash() => r'a4bceae6477f3f64e7e9fcd4863b6753e8ffdf8e';

/// Controller untuk aksi simpan, hapus, dan salin budget.

abstract class _$BudgetEditor extends $AsyncNotifier<void> {
  FutureOr<void> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<AsyncValue<void>, void>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<void>, void>,
              AsyncValue<void>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
