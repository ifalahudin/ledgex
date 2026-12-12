// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'settings_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Tema yang dibaca sebelum `runApp` (lihat `main.dart`), dipakai selama
/// [themePreferenceProvider] belum memuat agar tidak ada kedipan tema.

@ProviderFor(initialThemePreference)
final initialThemePreferenceProvider = InitialThemePreferenceProvider._();

/// Tema yang dibaca sebelum `runApp` (lihat `main.dart`), dipakai selama
/// [themePreferenceProvider] belum memuat agar tidak ada kedipan tema.

final class InitialThemePreferenceProvider
    extends
        $FunctionalProvider<ThemePreference, ThemePreference, ThemePreference>
    with $Provider<ThemePreference> {
  /// Tema yang dibaca sebelum `runApp` (lihat `main.dart`), dipakai selama
  /// [themePreferenceProvider] belum memuat agar tidak ada kedipan tema.
  InitialThemePreferenceProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'initialThemePreferenceProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$initialThemePreferenceHash();

  @$internal
  @override
  $ProviderElement<ThemePreference> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  ThemePreference create(Ref ref) {
    return initialThemePreference(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ThemePreference value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<ThemePreference>(value),
    );
  }
}

String _$initialThemePreferenceHash() =>
    r'e571e2d7e069215786dcb5e2a1aa66c4bd6b416e';

@ProviderFor(themePreference)
final themePreferenceProvider = ThemePreferenceProvider._();

final class ThemePreferenceProvider
    extends
        $FunctionalProvider<
          AsyncValue<ThemePreference>,
          ThemePreference,
          Stream<ThemePreference>
        >
    with $FutureModifier<ThemePreference>, $StreamProvider<ThemePreference> {
  ThemePreferenceProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'themePreferenceProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$themePreferenceHash();

  @$internal
  @override
  $StreamProviderElement<ThemePreference> $createElement(
    $ProviderPointer pointer,
  ) => $StreamProviderElement(pointer);

  @override
  Stream<ThemePreference> create(Ref ref) {
    return themePreference(ref);
  }
}

String _$themePreferenceHash() => r'19d8f4434926e9cdef9871d8ff74873fcf8104f1';

/// Tema yang sedang berlaku (tersimpan, atau nilai awal saat memuat).

@ProviderFor(currentThemePreference)
final currentThemePreferenceProvider = CurrentThemePreferenceProvider._();

/// Tema yang sedang berlaku (tersimpan, atau nilai awal saat memuat).

final class CurrentThemePreferenceProvider
    extends
        $FunctionalProvider<ThemePreference, ThemePreference, ThemePreference>
    with $Provider<ThemePreference> {
  /// Tema yang sedang berlaku (tersimpan, atau nilai awal saat memuat).
  CurrentThemePreferenceProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'currentThemePreferenceProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$currentThemePreferenceHash();

  @$internal
  @override
  $ProviderElement<ThemePreference> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  ThemePreference create(Ref ref) {
    return currentThemePreference(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ThemePreference value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<ThemePreference>(value),
    );
  }
}

String _$currentThemePreferenceHash() =>
    r'047c517d349faa3df2250f83028e2ea8380272a2';
