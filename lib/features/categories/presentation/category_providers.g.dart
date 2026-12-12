// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'category_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(categories)
final categoriesProvider = CategoriesFamily._();

final class CategoriesProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<Category>>,
          List<Category>,
          Stream<List<Category>>
        >
    with $FutureModifier<List<Category>>, $StreamProvider<List<Category>> {
  CategoriesProvider._({
    required CategoriesFamily super.from,
    required CategoryType super.argument,
  }) : super(
         retry: null,
         name: r'categoriesProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$categoriesHash();

  @override
  String toString() {
    return r'categoriesProvider'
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
    return categories(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is CategoriesProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$categoriesHash() => r'd8160a9f8e3879fb6ad96ee1746ecdd20cb0b0e9';

final class CategoriesFamily extends $Family
    with $FunctionalFamilyOverride<Stream<List<Category>>, CategoryType> {
  CategoriesFamily._()
    : super(
        retry: null,
        name: r'categoriesProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  CategoriesProvider call(CategoryType type) =>
      CategoriesProvider._(argument: type, from: this);

  @override
  String toString() => r'categoriesProvider';
}

/// Jenis kategori yang sedang ditampilkan di tab Kategori. Juga dipakai
/// tombol "Tambah Kategori" agar kategori baru langsung berjenis sama.

@ProviderFor(SelectedCategoryType)
final selectedCategoryTypeProvider = SelectedCategoryTypeProvider._();

/// Jenis kategori yang sedang ditampilkan di tab Kategori. Juga dipakai
/// tombol "Tambah Kategori" agar kategori baru langsung berjenis sama.
final class SelectedCategoryTypeProvider
    extends $NotifierProvider<SelectedCategoryType, CategoryType> {
  /// Jenis kategori yang sedang ditampilkan di tab Kategori. Juga dipakai
  /// tombol "Tambah Kategori" agar kategori baru langsung berjenis sama.
  SelectedCategoryTypeProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'selectedCategoryTypeProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$selectedCategoryTypeHash();

  @$internal
  @override
  SelectedCategoryType create() => SelectedCategoryType();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(CategoryType value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<CategoryType>(value),
    );
  }
}

String _$selectedCategoryTypeHash() =>
    r'819ffd01ab7da38ba19c4b9e18d5f9e54dd7e78e';

/// Jenis kategori yang sedang ditampilkan di tab Kategori. Juga dipakai
/// tombol "Tambah Kategori" agar kategori baru langsung berjenis sama.

abstract class _$SelectedCategoryType extends $Notifier<CategoryType> {
  CategoryType build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<CategoryType, CategoryType>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<CategoryType, CategoryType>,
              CategoryType,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

/// Satu kategori aktif berdasarkan id; `null` jika tidak ada / dihapus.

@ProviderFor(category)
final categoryProvider = CategoryFamily._();

/// Satu kategori aktif berdasarkan id; `null` jika tidak ada / dihapus.

final class CategoryProvider
    extends
        $FunctionalProvider<
          AsyncValue<Category?>,
          Category?,
          FutureOr<Category?>
        >
    with $FutureModifier<Category?>, $FutureProvider<Category?> {
  /// Satu kategori aktif berdasarkan id; `null` jika tidak ada / dihapus.
  CategoryProvider._({
    required CategoryFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'categoryProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$categoryHash();

  @override
  String toString() {
    return r'categoryProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<Category?> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<Category?> create(Ref ref) {
    final argument = this.argument as String;
    return category(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is CategoryProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$categoryHash() => r'3733ce3346da29e147fdaef87866846fd80f9042';

/// Satu kategori aktif berdasarkan id; `null` jika tidak ada / dihapus.

final class CategoryFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<Category?>, String> {
  CategoryFamily._()
    : super(
        retry: null,
        name: r'categoryProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// Satu kategori aktif berdasarkan id; `null` jika tidak ada / dihapus.

  CategoryProvider call(String id) =>
      CategoryProvider._(argument: id, from: this);

  @override
  String toString() => r'categoryProvider';
}

/// Controller untuk aksi simpan & hapus kategori.

@ProviderFor(CategoryEditor)
final categoryEditorProvider = CategoryEditorProvider._();

/// Controller untuk aksi simpan & hapus kategori.
final class CategoryEditorProvider
    extends $AsyncNotifierProvider<CategoryEditor, void> {
  /// Controller untuk aksi simpan & hapus kategori.
  CategoryEditorProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'categoryEditorProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$categoryEditorHash();

  @$internal
  @override
  CategoryEditor create() => CategoryEditor();
}

String _$categoryEditorHash() => r'99b351d2b7db26b9c0f5a9c9e3423763152f92d0';

/// Controller untuk aksi simpan & hapus kategori.

abstract class _$CategoryEditor extends $AsyncNotifier<void> {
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
