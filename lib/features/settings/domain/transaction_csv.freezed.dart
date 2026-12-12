// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'transaction_csv.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$TransactionCsvRow {

 String get id;/// Waktu lokal (presisi menit).
 DateTime get date; TransactionType get type; int get amount; String get accountName; String? get toAccountName; String? get categoryName; String? get note;
/// Create a copy of TransactionCsvRow
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TransactionCsvRowCopyWith<TransactionCsvRow> get copyWith => _$TransactionCsvRowCopyWithImpl<TransactionCsvRow>(this as TransactionCsvRow, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as TransactionCsvRow;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TransactionCsvRow&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.date, _this.date) || other.date == _this.date)&&(identical(other.type, _this.type) || other.type == _this.type)&&(identical(other.amount, _this.amount) || other.amount == _this.amount)&&(identical(other.accountName, _this.accountName) || other.accountName == _this.accountName)&&(identical(other.toAccountName, _this.toAccountName) || other.toAccountName == _this.toAccountName)&&(identical(other.categoryName, _this.categoryName) || other.categoryName == _this.categoryName)&&(identical(other.note, _this.note) || other.note == _this.note));
}


@override
int get hashCode {
  final _this = this as TransactionCsvRow;
  return Object.hash(runtimeType,_this.id,_this.date,_this.type,_this.amount,_this.accountName,_this.toAccountName,_this.categoryName,_this.note);
}

@override
String toString() {
  final _this = this as TransactionCsvRow;
  return 'TransactionCsvRow(id: ${_this.id}, date: ${_this.date}, type: ${_this.type}, amount: ${_this.amount}, accountName: ${_this.accountName}, toAccountName: ${_this.toAccountName}, categoryName: ${_this.categoryName}, note: ${_this.note})';
}


}

/// @nodoc
abstract mixin class $TransactionCsvRowCopyWith<$Res>  {
  factory $TransactionCsvRowCopyWith(TransactionCsvRow value, $Res Function(TransactionCsvRow) _then) = _$TransactionCsvRowCopyWithImpl;
@useResult
$Res call({
 String id, DateTime date, TransactionType type, int amount, String accountName, String? toAccountName, String? categoryName, String? note
});




}
/// @nodoc
class _$TransactionCsvRowCopyWithImpl<$Res>
    implements $TransactionCsvRowCopyWith<$Res> {
  _$TransactionCsvRowCopyWithImpl(this._self, this._then);

  final TransactionCsvRow _self;
  final $Res Function(TransactionCsvRow) _then;

/// Create a copy of TransactionCsvRow
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? date = null,Object? type = null,Object? amount = null,Object? accountName = null,Object? toAccountName = freezed,Object? categoryName = freezed,Object? note = freezed,}) {
  return _then(TransactionCsvRow(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as DateTime,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as TransactionType,amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as int,accountName: null == accountName ? _self.accountName : accountName // ignore: cast_nullable_to_non_nullable
as String,toAccountName: freezed == toAccountName ? _self.toAccountName : toAccountName // ignore: cast_nullable_to_non_nullable
as String?,categoryName: freezed == categoryName ? _self.categoryName : categoryName // ignore: cast_nullable_to_non_nullable
as String?,note: freezed == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [TransactionCsvRow].
extension TransactionCsvRowPatterns on TransactionCsvRow {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TransactionCsvRow value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TransactionCsvRow() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TransactionCsvRow value)  $default,){
final _that = this;
switch (_that) {
case _TransactionCsvRow():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TransactionCsvRow value)?  $default,){
final _that = this;
switch (_that) {
case _TransactionCsvRow() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  DateTime date,  TransactionType type,  int amount,  String accountName,  String? toAccountName,  String? categoryName,  String? note)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TransactionCsvRow() when $default != null:
return $default(_that.id,_that.date,_that.type,_that.amount,_that.accountName,_that.toAccountName,_that.categoryName,_that.note);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  DateTime date,  TransactionType type,  int amount,  String accountName,  String? toAccountName,  String? categoryName,  String? note)  $default,) {final _that = this;
switch (_that) {
case _TransactionCsvRow():
return $default(_that.id,_that.date,_that.type,_that.amount,_that.accountName,_that.toAccountName,_that.categoryName,_that.note);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  DateTime date,  TransactionType type,  int amount,  String accountName,  String? toAccountName,  String? categoryName,  String? note)?  $default,) {final _that = this;
switch (_that) {
case _TransactionCsvRow() when $default != null:
return $default(_that.id,_that.date,_that.type,_that.amount,_that.accountName,_that.toAccountName,_that.categoryName,_that.note);case _:
  return null;

}
}

}

/// @nodoc


class _TransactionCsvRow implements TransactionCsvRow {
  const _TransactionCsvRow({required this.id, required this.date, required this.type, required this.amount, required this.accountName, this.toAccountName, this.categoryName, this.note});
  

@override final  String id;
/// Waktu lokal (presisi menit).
@override final  DateTime date;
@override final  TransactionType type;
@override final  int amount;
@override final  String accountName;
@override final  String? toAccountName;
@override final  String? categoryName;
@override final  String? note;

/// Create a copy of TransactionCsvRow
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TransactionCsvRowCopyWith<_TransactionCsvRow> get copyWith => __$TransactionCsvRowCopyWithImpl<_TransactionCsvRow>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _TransactionCsvRow&&(identical(other.id, id) || other.id == id)&&(identical(other.date, date) || other.date == date)&&(identical(other.type, type) || other.type == type)&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.accountName, accountName) || other.accountName == accountName)&&(identical(other.toAccountName, toAccountName) || other.toAccountName == toAccountName)&&(identical(other.categoryName, categoryName) || other.categoryName == categoryName)&&(identical(other.note, note) || other.note == note));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,date,type,amount,accountName,toAccountName,categoryName,note);
}

@override
String toString() {
    return 'TransactionCsvRow(id: $id, date: $date, type: $type, amount: $amount, accountName: $accountName, toAccountName: $toAccountName, categoryName: $categoryName, note: $note)';
}


}

/// @nodoc
abstract mixin class _$TransactionCsvRowCopyWith<$Res> implements $TransactionCsvRowCopyWith<$Res> {
  factory _$TransactionCsvRowCopyWith(_TransactionCsvRow value, $Res Function(_TransactionCsvRow) _then) = __$TransactionCsvRowCopyWithImpl;
@override @useResult
$Res call({
 String id, DateTime date, TransactionType type, int amount, String accountName, String? toAccountName, String? categoryName, String? note
});




}
/// @nodoc
class __$TransactionCsvRowCopyWithImpl<$Res>
    implements _$TransactionCsvRowCopyWith<$Res> {
  __$TransactionCsvRowCopyWithImpl(this._self, this._then);

  final _TransactionCsvRow _self;
  final $Res Function(_TransactionCsvRow) _then;

/// Create a copy of TransactionCsvRow
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? date = null,Object? type = null,Object? amount = null,Object? accountName = null,Object? toAccountName = freezed,Object? categoryName = freezed,Object? note = freezed,}) {
  return _then(_TransactionCsvRow(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as DateTime,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as TransactionType,amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as int,accountName: null == accountName ? _self.accountName : accountName // ignore: cast_nullable_to_non_nullable
as String,toAccountName: freezed == toAccountName ? _self.toAccountName : toAccountName // ignore: cast_nullable_to_non_nullable
as String?,categoryName: freezed == categoryName ? _self.categoryName : categoryName // ignore: cast_nullable_to_non_nullable
as String?,note: freezed == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
