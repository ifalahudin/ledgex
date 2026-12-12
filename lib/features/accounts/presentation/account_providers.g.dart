// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'account_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(accounts)
final accountsProvider = AccountsProvider._();

final class AccountsProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<Account>>,
          List<Account>,
          Stream<List<Account>>
        >
    with $FutureModifier<List<Account>>, $StreamProvider<List<Account>> {
  AccountsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'accountsProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$accountsHash();

  @$internal
  @override
  $StreamProviderElement<List<Account>> $createElement(
    $ProviderPointer pointer,
  ) => $StreamProviderElement(pointer);

  @override
  Stream<List<Account>> create(Ref ref) {
    return accounts(ref);
  }
}

String _$accountsHash() => r'4f884db2e573f2913486a08f79dfac6fa099f952';

/// Satu akun berdasarkan id; `null` jika tidak ada / sudah dihapus.

@ProviderFor(account)
final accountProvider = AccountFamily._();

/// Satu akun berdasarkan id; `null` jika tidak ada / sudah dihapus.

final class AccountProvider
    extends
        $FunctionalProvider<AsyncValue<Account?>, Account?, FutureOr<Account?>>
    with $FutureModifier<Account?>, $FutureProvider<Account?> {
  /// Satu akun berdasarkan id; `null` jika tidak ada / sudah dihapus.
  AccountProvider._({
    required AccountFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'accountProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$accountHash();

  @override
  String toString() {
    return r'accountProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<Account?> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<Account?> create(Ref ref) {
    final argument = this.argument as String;
    return account(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is AccountProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$accountHash() => r'584530ab56a696cbcec6d18d659ef556a89c46b8';

/// Satu akun berdasarkan id; `null` jika tidak ada / sudah dihapus.

final class AccountFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<Account?>, String> {
  AccountFamily._()
    : super(
        retry: null,
        name: r'accountProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// Satu akun berdasarkan id; `null` jika tidak ada / sudah dihapus.

  AccountProvider call(String id) =>
      AccountProvider._(argument: id, from: this);

  @override
  String toString() => r'accountProvider';
}

/// Controller untuk aksi simpan & hapus akun. State-nya menandai proses
/// yang sedang berjalan (loading) atau error terakhir.

@ProviderFor(AccountEditor)
final accountEditorProvider = AccountEditorProvider._();

/// Controller untuk aksi simpan & hapus akun. State-nya menandai proses
/// yang sedang berjalan (loading) atau error terakhir.
final class AccountEditorProvider
    extends $AsyncNotifierProvider<AccountEditor, void> {
  /// Controller untuk aksi simpan & hapus akun. State-nya menandai proses
  /// yang sedang berjalan (loading) atau error terakhir.
  AccountEditorProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'accountEditorProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$accountEditorHash();

  @$internal
  @override
  AccountEditor create() => AccountEditor();
}

String _$accountEditorHash() => r'9e8a5d1579208eab4d5f0da5013da0b9aa1b05aa';

/// Controller untuk aksi simpan & hapus akun. State-nya menandai proses
/// yang sedang berjalan (loading) atau error terakhir.

abstract class _$AccountEditor extends $AsyncNotifier<void> {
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
