// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'settings_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Pengaturan yang dibaca sebelum `runApp` (lihat `main.dart`), dipakai
/// selama [preferencesProvider] belum memuat agar tema & bahasa tidak
/// berkedip dan rute awal (intro atau Beranda) sudah pasti.
///
/// `main.dart` **selalu** meng-override provider ini. Nilai bawaan hanya
/// dipakai jika tidak di-override (test): intro dianggap sudah dilihat.

@ProviderFor(initialPreferences)
final initialPreferencesProvider = InitialPreferencesProvider._();

/// Pengaturan yang dibaca sebelum `runApp` (lihat `main.dart`), dipakai
/// selama [preferencesProvider] belum memuat agar tema & bahasa tidak
/// berkedip dan rute awal (intro atau Beranda) sudah pasti.
///
/// `main.dart` **selalu** meng-override provider ini. Nilai bawaan hanya
/// dipakai jika tidak di-override (test): intro dianggap sudah dilihat.

final class InitialPreferencesProvider
    extends $FunctionalProvider<AppPreferences, AppPreferences, AppPreferences>
    with $Provider<AppPreferences> {
  /// Pengaturan yang dibaca sebelum `runApp` (lihat `main.dart`), dipakai
  /// selama [preferencesProvider] belum memuat agar tema & bahasa tidak
  /// berkedip dan rute awal (intro atau Beranda) sudah pasti.
  ///
  /// `main.dart` **selalu** meng-override provider ini. Nilai bawaan hanya
  /// dipakai jika tidak di-override (test): intro dianggap sudah dilihat.
  InitialPreferencesProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'initialPreferencesProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$initialPreferencesHash();

  @$internal
  @override
  $ProviderElement<AppPreferences> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  AppPreferences create(Ref ref) {
    return initialPreferences(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AppPreferences value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AppPreferences>(value),
    );
  }
}

String _$initialPreferencesHash() =>
    r'fb6641d47d2cadcd86d6acee6811cd39cd2f4f40';

@ProviderFor(preferences)
final preferencesProvider = PreferencesProvider._();

final class PreferencesProvider
    extends
        $FunctionalProvider<
          AsyncValue<AppPreferences>,
          AppPreferences,
          Stream<AppPreferences>
        >
    with $FutureModifier<AppPreferences>, $StreamProvider<AppPreferences> {
  PreferencesProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'preferencesProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$preferencesHash();

  @$internal
  @override
  $StreamProviderElement<AppPreferences> $createElement(
    $ProviderPointer pointer,
  ) => $StreamProviderElement(pointer);

  @override
  Stream<AppPreferences> create(Ref ref) {
    return preferences(ref);
  }
}

String _$preferencesHash() => r'23903185480e7f5a0ed45a5a783ae9c104989e4e';

/// Pengaturan yang sedang berlaku (tersimpan, atau nilai awal saat memuat).

@ProviderFor(currentPreferences)
final currentPreferencesProvider = CurrentPreferencesProvider._();

/// Pengaturan yang sedang berlaku (tersimpan, atau nilai awal saat memuat).

final class CurrentPreferencesProvider
    extends $FunctionalProvider<AppPreferences, AppPreferences, AppPreferences>
    with $Provider<AppPreferences> {
  /// Pengaturan yang sedang berlaku (tersimpan, atau nilai awal saat memuat).
  CurrentPreferencesProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'currentPreferencesProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$currentPreferencesHash();

  @$internal
  @override
  $ProviderElement<AppPreferences> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  AppPreferences create(Ref ref) {
    return currentPreferences(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AppPreferences value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AppPreferences>(value),
    );
  }
}

String _$currentPreferencesHash() =>
    r'97094d52105975c1b389525624e907de8dc29db0';

/// Aksi mengubah pengaturan. Setiap aksi mengembalikan `false` jika gagal
/// disimpan, supaya UI bisa memberi tahu user (bukan gagal diam-diam).

@ProviderFor(SettingsController)
final settingsControllerProvider = SettingsControllerProvider._();

/// Aksi mengubah pengaturan. Setiap aksi mengembalikan `false` jika gagal
/// disimpan, supaya UI bisa memberi tahu user (bukan gagal diam-diam).
final class SettingsControllerProvider
    extends $AsyncNotifierProvider<SettingsController, void> {
  /// Aksi mengubah pengaturan. Setiap aksi mengembalikan `false` jika gagal
  /// disimpan, supaya UI bisa memberi tahu user (bukan gagal diam-diam).
  SettingsControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'settingsControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$settingsControllerHash();

  @$internal
  @override
  SettingsController create() => SettingsController();
}

String _$settingsControllerHash() =>
    r'168355859255a7f885a0c5029f6230c3aa57b6c8';

/// Aksi mengubah pengaturan. Setiap aksi mengembalikan `false` jika gagal
/// disimpan, supaya UI bisa memberi tahu user (bukan gagal diam-diam).

abstract class _$SettingsController extends $AsyncNotifier<void> {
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
