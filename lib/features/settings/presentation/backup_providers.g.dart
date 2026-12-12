// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'backup_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Folder tempat file export ditulis sebelum dibagikan. Di-override di test.

@ProviderFor(backupDirectory)
final backupDirectoryProvider = BackupDirectoryProvider._();

/// Folder tempat file export ditulis sebelum dibagikan. Di-override di test.

final class BackupDirectoryProvider
    extends
        $FunctionalProvider<
          DirectoryResolver,
          DirectoryResolver,
          DirectoryResolver
        >
    with $Provider<DirectoryResolver> {
  /// Folder tempat file export ditulis sebelum dibagikan. Di-override di test.
  BackupDirectoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'backupDirectoryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$backupDirectoryHash();

  @$internal
  @override
  $ProviderElement<DirectoryResolver> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  DirectoryResolver create(Ref ref) {
    return backupDirectory(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(DirectoryResolver value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<DirectoryResolver>(value),
    );
  }
}

String _$backupDirectoryHash() => r'ff663bedad57655a788367d091bc77a87967f7fb';

/// Membuka share sheet untuk file export. Di-override di test.

@ProviderFor(shareBackupFile)
final shareBackupFileProvider = ShareBackupFileProvider._();

/// Membuka share sheet untuk file export. Di-override di test.

final class ShareBackupFileProvider
    extends $FunctionalProvider<BackupSharer, BackupSharer, BackupSharer>
    with $Provider<BackupSharer> {
  /// Membuka share sheet untuk file export. Di-override di test.
  ShareBackupFileProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'shareBackupFileProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$shareBackupFileHash();

  @$internal
  @override
  $ProviderElement<BackupSharer> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  BackupSharer create(Ref ref) {
    return shareBackupFile(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(BackupSharer value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<BackupSharer>(value),
    );
  }
}

String _$shareBackupFileHash() => r'4b6e0ccccc3a9a0be383f425f8aea081a752bbbc';

@ProviderFor(csvBackupService)
final csvBackupServiceProvider = CsvBackupServiceProvider._();

final class CsvBackupServiceProvider
    extends
        $FunctionalProvider<
          CsvBackupService,
          CsvBackupService,
          CsvBackupService
        >
    with $Provider<CsvBackupService> {
  CsvBackupServiceProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'csvBackupServiceProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$csvBackupServiceHash();

  @$internal
  @override
  $ProviderElement<CsvBackupService> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  CsvBackupService create(Ref ref) {
    return csvBackupService(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(CsvBackupService value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<CsvBackupService>(value),
    );
  }
}

String _$csvBackupServiceHash() => r'eb9432fdbd001d04c365e2a21040390e4f648d26';

/// Status aksi export (loading / error) untuk UI.

@ProviderFor(CsvExporter)
final csvExporterProvider = CsvExporterProvider._();

/// Status aksi export (loading / error) untuk UI.
final class CsvExporterProvider
    extends $AsyncNotifierProvider<CsvExporter, void> {
  /// Status aksi export (loading / error) untuk UI.
  CsvExporterProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'csvExporterProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$csvExporterHash();

  @$internal
  @override
  CsvExporter create() => CsvExporter();
}

String _$csvExporterHash() => r'591bde0b80ca15e9107ac292b95a504127f08509';

/// Status aksi export (loading / error) untuk UI.

abstract class _$CsvExporter extends $AsyncNotifier<void> {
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

/// Pemilih file CSV untuk import. Di-override di test.

@ProviderFor(pickBackupFile)
final pickBackupFileProvider = PickBackupFileProvider._();

/// Pemilih file CSV untuk import. Di-override di test.

final class PickBackupFileProvider
    extends $FunctionalProvider<BackupPicker, BackupPicker, BackupPicker>
    with $Provider<BackupPicker> {
  /// Pemilih file CSV untuk import. Di-override di test.
  PickBackupFileProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'pickBackupFileProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$pickBackupFileHash();

  @$internal
  @override
  $ProviderElement<BackupPicker> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  BackupPicker create(Ref ref) {
    return pickBackupFile(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(BackupPicker value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<BackupPicker>(value),
    );
  }
}

String _$pickBackupFileHash() => r'aaccad0061198c5903c9a97a16a13fb536aeb593';

@ProviderFor(csvImportService)
final csvImportServiceProvider = CsvImportServiceProvider._();

final class CsvImportServiceProvider
    extends
        $FunctionalProvider<
          CsvImportService,
          CsvImportService,
          CsvImportService
        >
    with $Provider<CsvImportService> {
  CsvImportServiceProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'csvImportServiceProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$csvImportServiceHash();

  @$internal
  @override
  $ProviderElement<CsvImportService> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  CsvImportService create(Ref ref) {
    return csvImportService(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(CsvImportService value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<CsvImportService>(value),
    );
  }
}

String _$csvImportServiceHash() => r'70b73115bc20f156da00783a5eefd0bb6cc6825a';

/// Alur import: pilih file -> pratinjau -> (user setuju) -> tulis.

@ProviderFor(CsvImporter)
final csvImporterProvider = CsvImporterProvider._();

/// Alur import: pilih file -> pratinjau -> (user setuju) -> tulis.
final class CsvImporterProvider
    extends $AsyncNotifierProvider<CsvImporter, void> {
  /// Alur import: pilih file -> pratinjau -> (user setuju) -> tulis.
  CsvImporterProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'csvImporterProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$csvImporterHash();

  @$internal
  @override
  CsvImporter create() => CsvImporter();
}

String _$csvImporterHash() => r'c18a14d95041905de8ea45bb47ec96ac3a73d80e';

/// Alur import: pilih file -> pratinjau -> (user setuju) -> tulis.

abstract class _$CsvImporter extends $AsyncNotifier<void> {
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
