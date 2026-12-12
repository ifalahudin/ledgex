// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'transaction_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Transaksi pada bulan yang dipilih (`selectedMonthProvider`).

@ProviderFor(monthTransactions)
final monthTransactionsProvider = MonthTransactionsProvider._();

/// Transaksi pada bulan yang dipilih (`selectedMonthProvider`).

final class MonthTransactionsProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<TransactionDetails>>,
          List<TransactionDetails>,
          Stream<List<TransactionDetails>>
        >
    with
        $FutureModifier<List<TransactionDetails>>,
        $StreamProvider<List<TransactionDetails>> {
  /// Transaksi pada bulan yang dipilih (`selectedMonthProvider`).
  MonthTransactionsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'monthTransactionsProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$monthTransactionsHash();

  @$internal
  @override
  $StreamProviderElement<List<TransactionDetails>> $createElement(
    $ProviderPointer pointer,
  ) => $StreamProviderElement(pointer);

  @override
  Stream<List<TransactionDetails>> create(Ref ref) {
    return monthTransactions(ref);
  }
}

String _$monthTransactionsHash() => r'f3e925ae9dc1fa48bfa9b91fbf3b8271a79260de';

@ProviderFor(transaction)
final transactionProvider = TransactionFamily._();

final class TransactionProvider
    extends
        $FunctionalProvider<
          AsyncValue<TransactionDetails?>,
          TransactionDetails?,
          Stream<TransactionDetails?>
        >
    with
        $FutureModifier<TransactionDetails?>,
        $StreamProvider<TransactionDetails?> {
  TransactionProvider._({
    required TransactionFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'transactionProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$transactionHash();

  @override
  String toString() {
    return r'transactionProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $StreamProviderElement<TransactionDetails?> $createElement(
    $ProviderPointer pointer,
  ) => $StreamProviderElement(pointer);

  @override
  Stream<TransactionDetails?> create(Ref ref) {
    final argument = this.argument as String;
    return transaction(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is TransactionProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$transactionHash() => r'ed8156f17cc9da75607c61707b99700247a87376';

final class TransactionFamily extends $Family
    with $FunctionalFamilyOverride<Stream<TransactionDetails?>, String> {
  TransactionFamily._()
    : super(
        retry: null,
        name: r'transactionProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  TransactionProvider call(String id) =>
      TransactionProvider._(argument: id, from: this);

  @override
  String toString() => r'transactionProvider';
}

/// Pilihan akun di form transaksi.

@ProviderFor(transactionAccountOptions)
final transactionAccountOptionsProvider = TransactionAccountOptionsProvider._();

/// Pilihan akun di form transaksi.

final class TransactionAccountOptionsProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<Account>>,
          List<Account>,
          Stream<List<Account>>
        >
    with $FutureModifier<List<Account>>, $StreamProvider<List<Account>> {
  /// Pilihan akun di form transaksi.
  TransactionAccountOptionsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'transactionAccountOptionsProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$transactionAccountOptionsHash();

  @$internal
  @override
  $StreamProviderElement<List<Account>> $createElement(
    $ProviderPointer pointer,
  ) => $StreamProviderElement(pointer);

  @override
  Stream<List<Account>> create(Ref ref) {
    return transactionAccountOptions(ref);
  }
}

String _$transactionAccountOptionsHash() =>
    r'dcf577d48180f9e89ee7d1b13e51ec536605b6eb';

/// Pilihan kategori di form transaksi.

@ProviderFor(transactionCategoryOptions)
final transactionCategoryOptionsProvider = TransactionCategoryOptionsFamily._();

/// Pilihan kategori di form transaksi.

final class TransactionCategoryOptionsProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<Category>>,
          List<Category>,
          Stream<List<Category>>
        >
    with $FutureModifier<List<Category>>, $StreamProvider<List<Category>> {
  /// Pilihan kategori di form transaksi.
  TransactionCategoryOptionsProvider._({
    required TransactionCategoryOptionsFamily super.from,
    required CategoryType super.argument,
  }) : super(
         retry: null,
         name: r'transactionCategoryOptionsProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$transactionCategoryOptionsHash();

  @override
  String toString() {
    return r'transactionCategoryOptionsProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $StreamProviderElement<List<Category>> $createElement(
    $ProviderPointer pointer,
  ) => $StreamProviderElement(pointer);

  @override
  Stream<List<Category>> create(Ref ref) {
    final argument = this.argument as CategoryType;
    return transactionCategoryOptions(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is TransactionCategoryOptionsProvider &&
        other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$transactionCategoryOptionsHash() =>
    r'034e96462b7b70574e40757e52dc154b1a9aef04';

/// Pilihan kategori di form transaksi.

final class TransactionCategoryOptionsFamily extends $Family
    with $FunctionalFamilyOverride<Stream<List<Category>>, CategoryType> {
  TransactionCategoryOptionsFamily._()
    : super(
        retry: null,
        name: r'transactionCategoryOptionsProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// Pilihan kategori di form transaksi.

  TransactionCategoryOptionsProvider call(CategoryType type) =>
      TransactionCategoryOptionsProvider._(argument: type, from: this);

  @override
  String toString() => r'transactionCategoryOptionsProvider';
}

/// Controller untuk aksi simpan & hapus transaksi.

@ProviderFor(TransactionEditor)
final transactionEditorProvider = TransactionEditorProvider._();

/// Controller untuk aksi simpan & hapus transaksi.
final class TransactionEditorProvider
    extends $AsyncNotifierProvider<TransactionEditor, void> {
  /// Controller untuk aksi simpan & hapus transaksi.
  TransactionEditorProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'transactionEditorProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$transactionEditorHash();

  @$internal
  @override
  TransactionEditor create() => TransactionEditor();
}

String _$transactionEditorHash() => r'49b8e3e78dc8d39999fa3f239628c00e474e0fa7';

/// Controller untuk aksi simpan & hapus transaksi.

abstract class _$TransactionEditor extends $AsyncNotifier<void> {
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
