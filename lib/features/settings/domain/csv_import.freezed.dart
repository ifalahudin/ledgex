// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'csv_import.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ImportPreview {

/// Jumlah baris transaksi di file.
 int get total;/// Transaksi yang akan ditambahkan.
 int get newCount;/// Transaksi yang dilewati karena `id`-nya sudah ada di database
/// (termasuk yang pernah dihapus) atau muncul dua kali di file.
 int get duplicateCount;/// Jumlah baris saldo awal akun di file (0 untuk file v1).
 int get accountRows;/// Akun yang belum ada dan akan dibuat. Saldo awal & jenisnya diambil
/// dari baris `saldo_awal`; jika tidak ada, jenis "Lainnya" dan Rp0.
 List<NewAccount> get newAccounts;/// Kategori yang belum ada dan akan dibuat (ikon "Lainnya").
 List<NewCategory> get newCategories;
/// Create a copy of ImportPreview
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ImportPreviewCopyWith<ImportPreview> get copyWith => _$ImportPreviewCopyWithImpl<ImportPreview>(this as ImportPreview, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as ImportPreview;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ImportPreview&&(identical(other.total, _this.total) || other.total == _this.total)&&(identical(other.newCount, _this.newCount) || other.newCount == _this.newCount)&&(identical(other.duplicateCount, _this.duplicateCount) || other.duplicateCount == _this.duplicateCount)&&(identical(other.accountRows, _this.accountRows) || other.accountRows == _this.accountRows)&&const DeepCollectionEquality().equals(other.newAccounts, _this.newAccounts)&&const DeepCollectionEquality().equals(other.newCategories, _this.newCategories));
}


@override
int get hashCode {
  final _this = this as ImportPreview;
  return Object.hash(runtimeType,_this.total,_this.newCount,_this.duplicateCount,_this.accountRows,const DeepCollectionEquality().hash(_this.newAccounts),const DeepCollectionEquality().hash(_this.newCategories));
}

@override
String toString() {
  final _this = this as ImportPreview;
  return 'ImportPreview(total: ${_this.total}, newCount: ${_this.newCount}, duplicateCount: ${_this.duplicateCount}, accountRows: ${_this.accountRows}, newAccounts: ${_this.newAccounts}, newCategories: ${_this.newCategories})';
}


}

/// @nodoc
abstract mixin class $ImportPreviewCopyWith<$Res>  {
  factory $ImportPreviewCopyWith(ImportPreview value, $Res Function(ImportPreview) _then) = _$ImportPreviewCopyWithImpl;
@useResult
$Res call({
 int total, int newCount, int duplicateCount, int accountRows, List<NewAccount> newAccounts, List<NewCategory> newCategories
});




}
/// @nodoc
class _$ImportPreviewCopyWithImpl<$Res>
    implements $ImportPreviewCopyWith<$Res> {
  _$ImportPreviewCopyWithImpl(this._self, this._then);

  final ImportPreview _self;
  final $Res Function(ImportPreview) _then;

/// Create a copy of ImportPreview
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? total = null,Object? newCount = null,Object? duplicateCount = null,Object? accountRows = null,Object? newAccounts = null,Object? newCategories = null,}) {
  return _then(ImportPreview(
total: null == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as int,newCount: null == newCount ? _self.newCount : newCount // ignore: cast_nullable_to_non_nullable
as int,duplicateCount: null == duplicateCount ? _self.duplicateCount : duplicateCount // ignore: cast_nullable_to_non_nullable
as int,accountRows: null == accountRows ? _self.accountRows : accountRows // ignore: cast_nullable_to_non_nullable
as int,newAccounts: null == newAccounts ? _self.newAccounts : newAccounts // ignore: cast_nullable_to_non_nullable
as List<NewAccount>,newCategories: null == newCategories ? _self.newCategories : newCategories // ignore: cast_nullable_to_non_nullable
as List<NewCategory>,
  ));
}

}


/// Adds pattern-matching-related methods to [ImportPreview].
extension ImportPreviewPatterns on ImportPreview {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ImportPreview value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ImportPreview() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ImportPreview value)  $default,){
final _that = this;
switch (_that) {
case _ImportPreview():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ImportPreview value)?  $default,){
final _that = this;
switch (_that) {
case _ImportPreview() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int total,  int newCount,  int duplicateCount,  int accountRows,  List<NewAccount> newAccounts,  List<NewCategory> newCategories)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ImportPreview() when $default != null:
return $default(_that.total,_that.newCount,_that.duplicateCount,_that.accountRows,_that.newAccounts,_that.newCategories);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int total,  int newCount,  int duplicateCount,  int accountRows,  List<NewAccount> newAccounts,  List<NewCategory> newCategories)  $default,) {final _that = this;
switch (_that) {
case _ImportPreview():
return $default(_that.total,_that.newCount,_that.duplicateCount,_that.accountRows,_that.newAccounts,_that.newCategories);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int total,  int newCount,  int duplicateCount,  int accountRows,  List<NewAccount> newAccounts,  List<NewCategory> newCategories)?  $default,) {final _that = this;
switch (_that) {
case _ImportPreview() when $default != null:
return $default(_that.total,_that.newCount,_that.duplicateCount,_that.accountRows,_that.newAccounts,_that.newCategories);case _:
  return null;

}
}

}

/// @nodoc


class _ImportPreview extends ImportPreview {
  const _ImportPreview({required this.total, required this.newCount, required this.duplicateCount, this.accountRows = 0,  List<NewAccount> newAccounts = const <NewAccount>[],  List<NewCategory> newCategories = const <NewCategory>[]}): _newAccounts = newAccounts,_newCategories = newCategories,super._();
  

/// Jumlah baris transaksi di file.
@override final  int total;
/// Transaksi yang akan ditambahkan.
@override final  int newCount;
/// Transaksi yang dilewati karena `id`-nya sudah ada di database
/// (termasuk yang pernah dihapus) atau muncul dua kali di file.
@override final  int duplicateCount;
/// Jumlah baris saldo awal akun di file (0 untuk file v1).
@override@JsonKey() final  int accountRows;
/// Akun yang belum ada dan akan dibuat. Saldo awal & jenisnya diambil
/// dari baris `saldo_awal`; jika tidak ada, jenis "Lainnya" dan Rp0.
 final  List<NewAccount> _newAccounts;
/// Akun yang belum ada dan akan dibuat. Saldo awal & jenisnya diambil
/// dari baris `saldo_awal`; jika tidak ada, jenis "Lainnya" dan Rp0.
@override@JsonKey() List<NewAccount> get newAccounts {
  if (_newAccounts is EqualUnmodifiableListView) return _newAccounts;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_newAccounts);
}

/// Kategori yang belum ada dan akan dibuat (ikon "Lainnya").
 final  List<NewCategory> _newCategories;
/// Kategori yang belum ada dan akan dibuat (ikon "Lainnya").
@override@JsonKey() List<NewCategory> get newCategories {
  if (_newCategories is EqualUnmodifiableListView) return _newCategories;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_newCategories);
}


/// Create a copy of ImportPreview
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ImportPreviewCopyWith<_ImportPreview> get copyWith => __$ImportPreviewCopyWithImpl<_ImportPreview>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ImportPreview&&(identical(other.total, total) || other.total == total)&&(identical(other.newCount, newCount) || other.newCount == newCount)&&(identical(other.duplicateCount, duplicateCount) || other.duplicateCount == duplicateCount)&&(identical(other.accountRows, accountRows) || other.accountRows == accountRows)&&const DeepCollectionEquality().equals(other.newAccounts, _newAccounts)&&const DeepCollectionEquality().equals(other.newCategories, _newCategories));
}


@override
int get hashCode {
    return Object.hash(runtimeType,total,newCount,duplicateCount,accountRows,const DeepCollectionEquality().hash(_newAccounts),const DeepCollectionEquality().hash(_newCategories));
}

@override
String toString() {
    return 'ImportPreview(total: $total, newCount: $newCount, duplicateCount: $duplicateCount, accountRows: $accountRows, newAccounts: $newAccounts, newCategories: $newCategories)';
}


}

/// @nodoc
abstract mixin class _$ImportPreviewCopyWith<$Res> implements $ImportPreviewCopyWith<$Res> {
  factory _$ImportPreviewCopyWith(_ImportPreview value, $Res Function(_ImportPreview) _then) = __$ImportPreviewCopyWithImpl;
@override @useResult
$Res call({
 int total, int newCount, int duplicateCount, int accountRows, List<NewAccount> newAccounts, List<NewCategory> newCategories
});




}
/// @nodoc
class __$ImportPreviewCopyWithImpl<$Res>
    implements _$ImportPreviewCopyWith<$Res> {
  __$ImportPreviewCopyWithImpl(this._self, this._then);

  final _ImportPreview _self;
  final $Res Function(_ImportPreview) _then;

/// Create a copy of ImportPreview
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? total = null,Object? newCount = null,Object? duplicateCount = null,Object? accountRows = null,Object? newAccounts = null,Object? newCategories = null,}) {
  return _then(_ImportPreview(
total: null == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as int,newCount: null == newCount ? _self.newCount : newCount // ignore: cast_nullable_to_non_nullable
as int,duplicateCount: null == duplicateCount ? _self.duplicateCount : duplicateCount // ignore: cast_nullable_to_non_nullable
as int,accountRows: null == accountRows ? _self.accountRows : accountRows // ignore: cast_nullable_to_non_nullable
as int,newAccounts: null == newAccounts ? _self._newAccounts : newAccounts // ignore: cast_nullable_to_non_nullable
as List<NewAccount>,newCategories: null == newCategories ? _self._newCategories : newCategories // ignore: cast_nullable_to_non_nullable
as List<NewCategory>,
  ));
}


}

// dart format on
