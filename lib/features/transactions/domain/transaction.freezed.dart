// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'transaction.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$TransactionDraft {

 TransactionType get type; int get amount; DateTime get date; String get accountId;/// Wajib untuk transfer, harus null untuk pemasukan/pengeluaran.
 String? get toAccountId;/// Wajib untuk pemasukan/pengeluaran, harus null untuk transfer.
 String? get categoryId; String? get note;
/// Create a copy of TransactionDraft
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TransactionDraftCopyWith<TransactionDraft> get copyWith => _$TransactionDraftCopyWithImpl<TransactionDraft>(this as TransactionDraft, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as TransactionDraft;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TransactionDraft&&(identical(other.type, _this.type) || other.type == _this.type)&&(identical(other.amount, _this.amount) || other.amount == _this.amount)&&(identical(other.date, _this.date) || other.date == _this.date)&&(identical(other.accountId, _this.accountId) || other.accountId == _this.accountId)&&(identical(other.toAccountId, _this.toAccountId) || other.toAccountId == _this.toAccountId)&&(identical(other.categoryId, _this.categoryId) || other.categoryId == _this.categoryId)&&(identical(other.note, _this.note) || other.note == _this.note));
}


@override
int get hashCode {
  final _this = this as TransactionDraft;
  return Object.hash(runtimeType,_this.type,_this.amount,_this.date,_this.accountId,_this.toAccountId,_this.categoryId,_this.note);
}

@override
String toString() {
  final _this = this as TransactionDraft;
  return 'TransactionDraft(type: ${_this.type}, amount: ${_this.amount}, date: ${_this.date}, accountId: ${_this.accountId}, toAccountId: ${_this.toAccountId}, categoryId: ${_this.categoryId}, note: ${_this.note})';
}


}

/// @nodoc
abstract mixin class $TransactionDraftCopyWith<$Res>  {
  factory $TransactionDraftCopyWith(TransactionDraft value, $Res Function(TransactionDraft) _then) = _$TransactionDraftCopyWithImpl;
@useResult
$Res call({
 TransactionType type, int amount, DateTime date, String accountId, String? toAccountId, String? categoryId, String? note
});




}
/// @nodoc
class _$TransactionDraftCopyWithImpl<$Res>
    implements $TransactionDraftCopyWith<$Res> {
  _$TransactionDraftCopyWithImpl(this._self, this._then);

  final TransactionDraft _self;
  final $Res Function(TransactionDraft) _then;

/// Create a copy of TransactionDraft
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? type = null,Object? amount = null,Object? date = null,Object? accountId = null,Object? toAccountId = freezed,Object? categoryId = freezed,Object? note = freezed,}) {
  return _then(TransactionDraft(
type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as TransactionType,amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as int,date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as DateTime,accountId: null == accountId ? _self.accountId : accountId // ignore: cast_nullable_to_non_nullable
as String,toAccountId: freezed == toAccountId ? _self.toAccountId : toAccountId // ignore: cast_nullable_to_non_nullable
as String?,categoryId: freezed == categoryId ? _self.categoryId : categoryId // ignore: cast_nullable_to_non_nullable
as String?,note: freezed == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [TransactionDraft].
extension TransactionDraftPatterns on TransactionDraft {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TransactionDraft value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TransactionDraft() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TransactionDraft value)  $default,){
final _that = this;
switch (_that) {
case _TransactionDraft():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TransactionDraft value)?  $default,){
final _that = this;
switch (_that) {
case _TransactionDraft() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( TransactionType type,  int amount,  DateTime date,  String accountId,  String? toAccountId,  String? categoryId,  String? note)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TransactionDraft() when $default != null:
return $default(_that.type,_that.amount,_that.date,_that.accountId,_that.toAccountId,_that.categoryId,_that.note);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( TransactionType type,  int amount,  DateTime date,  String accountId,  String? toAccountId,  String? categoryId,  String? note)  $default,) {final _that = this;
switch (_that) {
case _TransactionDraft():
return $default(_that.type,_that.amount,_that.date,_that.accountId,_that.toAccountId,_that.categoryId,_that.note);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( TransactionType type,  int amount,  DateTime date,  String accountId,  String? toAccountId,  String? categoryId,  String? note)?  $default,) {final _that = this;
switch (_that) {
case _TransactionDraft() when $default != null:
return $default(_that.type,_that.amount,_that.date,_that.accountId,_that.toAccountId,_that.categoryId,_that.note);case _:
  return null;

}
}

}

/// @nodoc


class _TransactionDraft extends TransactionDraft {
  const _TransactionDraft({required this.type, required this.amount, required this.date, required this.accountId, this.toAccountId, this.categoryId, this.note}): super._();
  

@override final  TransactionType type;
@override final  int amount;
@override final  DateTime date;
@override final  String accountId;
/// Wajib untuk transfer, harus null untuk pemasukan/pengeluaran.
@override final  String? toAccountId;
/// Wajib untuk pemasukan/pengeluaran, harus null untuk transfer.
@override final  String? categoryId;
@override final  String? note;

/// Create a copy of TransactionDraft
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TransactionDraftCopyWith<_TransactionDraft> get copyWith => __$TransactionDraftCopyWithImpl<_TransactionDraft>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _TransactionDraft&&(identical(other.type, type) || other.type == type)&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.date, date) || other.date == date)&&(identical(other.accountId, accountId) || other.accountId == accountId)&&(identical(other.toAccountId, toAccountId) || other.toAccountId == toAccountId)&&(identical(other.categoryId, categoryId) || other.categoryId == categoryId)&&(identical(other.note, note) || other.note == note));
}


@override
int get hashCode {
    return Object.hash(runtimeType,type,amount,date,accountId,toAccountId,categoryId,note);
}

@override
String toString() {
    return 'TransactionDraft(type: $type, amount: $amount, date: $date, accountId: $accountId, toAccountId: $toAccountId, categoryId: $categoryId, note: $note)';
}


}

/// @nodoc
abstract mixin class _$TransactionDraftCopyWith<$Res> implements $TransactionDraftCopyWith<$Res> {
  factory _$TransactionDraftCopyWith(_TransactionDraft value, $Res Function(_TransactionDraft) _then) = __$TransactionDraftCopyWithImpl;
@override @useResult
$Res call({
 TransactionType type, int amount, DateTime date, String accountId, String? toAccountId, String? categoryId, String? note
});




}
/// @nodoc
class __$TransactionDraftCopyWithImpl<$Res>
    implements _$TransactionDraftCopyWith<$Res> {
  __$TransactionDraftCopyWithImpl(this._self, this._then);

  final _TransactionDraft _self;
  final $Res Function(_TransactionDraft) _then;

/// Create a copy of TransactionDraft
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? type = null,Object? amount = null,Object? date = null,Object? accountId = null,Object? toAccountId = freezed,Object? categoryId = freezed,Object? note = freezed,}) {
  return _then(_TransactionDraft(
type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as TransactionType,amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as int,date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as DateTime,accountId: null == accountId ? _self.accountId : accountId // ignore: cast_nullable_to_non_nullable
as String,toAccountId: freezed == toAccountId ? _self.toAccountId : toAccountId // ignore: cast_nullable_to_non_nullable
as String?,categoryId: freezed == categoryId ? _self.categoryId : categoryId // ignore: cast_nullable_to_non_nullable
as String?,note: freezed == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

/// @nodoc
mixin _$TransactionDetails {

 String get id; TransactionType get type; int get amount; DateTime get date; String get accountId; String get accountName; String? get toAccountId; String? get toAccountName; String? get categoryId; String? get categoryName; String? get categoryIcon; String? get note;
/// Create a copy of TransactionDetails
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TransactionDetailsCopyWith<TransactionDetails> get copyWith => _$TransactionDetailsCopyWithImpl<TransactionDetails>(this as TransactionDetails, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as TransactionDetails;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TransactionDetails&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.type, _this.type) || other.type == _this.type)&&(identical(other.amount, _this.amount) || other.amount == _this.amount)&&(identical(other.date, _this.date) || other.date == _this.date)&&(identical(other.accountId, _this.accountId) || other.accountId == _this.accountId)&&(identical(other.accountName, _this.accountName) || other.accountName == _this.accountName)&&(identical(other.toAccountId, _this.toAccountId) || other.toAccountId == _this.toAccountId)&&(identical(other.toAccountName, _this.toAccountName) || other.toAccountName == _this.toAccountName)&&(identical(other.categoryId, _this.categoryId) || other.categoryId == _this.categoryId)&&(identical(other.categoryName, _this.categoryName) || other.categoryName == _this.categoryName)&&(identical(other.categoryIcon, _this.categoryIcon) || other.categoryIcon == _this.categoryIcon)&&(identical(other.note, _this.note) || other.note == _this.note));
}


@override
int get hashCode {
  final _this = this as TransactionDetails;
  return Object.hash(runtimeType,_this.id,_this.type,_this.amount,_this.date,_this.accountId,_this.accountName,_this.toAccountId,_this.toAccountName,_this.categoryId,_this.categoryName,_this.categoryIcon,_this.note);
}

@override
String toString() {
  final _this = this as TransactionDetails;
  return 'TransactionDetails(id: ${_this.id}, type: ${_this.type}, amount: ${_this.amount}, date: ${_this.date}, accountId: ${_this.accountId}, accountName: ${_this.accountName}, toAccountId: ${_this.toAccountId}, toAccountName: ${_this.toAccountName}, categoryId: ${_this.categoryId}, categoryName: ${_this.categoryName}, categoryIcon: ${_this.categoryIcon}, note: ${_this.note})';
}


}

/// @nodoc
abstract mixin class $TransactionDetailsCopyWith<$Res>  {
  factory $TransactionDetailsCopyWith(TransactionDetails value, $Res Function(TransactionDetails) _then) = _$TransactionDetailsCopyWithImpl;
@useResult
$Res call({
 String id, TransactionType type, int amount, DateTime date, String accountId, String accountName, String? toAccountId, String? toAccountName, String? categoryId, String? categoryName, String? categoryIcon, String? note
});




}
/// @nodoc
class _$TransactionDetailsCopyWithImpl<$Res>
    implements $TransactionDetailsCopyWith<$Res> {
  _$TransactionDetailsCopyWithImpl(this._self, this._then);

  final TransactionDetails _self;
  final $Res Function(TransactionDetails) _then;

/// Create a copy of TransactionDetails
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? type = null,Object? amount = null,Object? date = null,Object? accountId = null,Object? accountName = null,Object? toAccountId = freezed,Object? toAccountName = freezed,Object? categoryId = freezed,Object? categoryName = freezed,Object? categoryIcon = freezed,Object? note = freezed,}) {
  return _then(TransactionDetails(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as TransactionType,amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as int,date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as DateTime,accountId: null == accountId ? _self.accountId : accountId // ignore: cast_nullable_to_non_nullable
as String,accountName: null == accountName ? _self.accountName : accountName // ignore: cast_nullable_to_non_nullable
as String,toAccountId: freezed == toAccountId ? _self.toAccountId : toAccountId // ignore: cast_nullable_to_non_nullable
as String?,toAccountName: freezed == toAccountName ? _self.toAccountName : toAccountName // ignore: cast_nullable_to_non_nullable
as String?,categoryId: freezed == categoryId ? _self.categoryId : categoryId // ignore: cast_nullable_to_non_nullable
as String?,categoryName: freezed == categoryName ? _self.categoryName : categoryName // ignore: cast_nullable_to_non_nullable
as String?,categoryIcon: freezed == categoryIcon ? _self.categoryIcon : categoryIcon // ignore: cast_nullable_to_non_nullable
as String?,note: freezed == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [TransactionDetails].
extension TransactionDetailsPatterns on TransactionDetails {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TransactionDetails value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TransactionDetails() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TransactionDetails value)  $default,){
final _that = this;
switch (_that) {
case _TransactionDetails():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TransactionDetails value)?  $default,){
final _that = this;
switch (_that) {
case _TransactionDetails() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  TransactionType type,  int amount,  DateTime date,  String accountId,  String accountName,  String? toAccountId,  String? toAccountName,  String? categoryId,  String? categoryName,  String? categoryIcon,  String? note)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TransactionDetails() when $default != null:
return $default(_that.id,_that.type,_that.amount,_that.date,_that.accountId,_that.accountName,_that.toAccountId,_that.toAccountName,_that.categoryId,_that.categoryName,_that.categoryIcon,_that.note);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  TransactionType type,  int amount,  DateTime date,  String accountId,  String accountName,  String? toAccountId,  String? toAccountName,  String? categoryId,  String? categoryName,  String? categoryIcon,  String? note)  $default,) {final _that = this;
switch (_that) {
case _TransactionDetails():
return $default(_that.id,_that.type,_that.amount,_that.date,_that.accountId,_that.accountName,_that.toAccountId,_that.toAccountName,_that.categoryId,_that.categoryName,_that.categoryIcon,_that.note);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  TransactionType type,  int amount,  DateTime date,  String accountId,  String accountName,  String? toAccountId,  String? toAccountName,  String? categoryId,  String? categoryName,  String? categoryIcon,  String? note)?  $default,) {final _that = this;
switch (_that) {
case _TransactionDetails() when $default != null:
return $default(_that.id,_that.type,_that.amount,_that.date,_that.accountId,_that.accountName,_that.toAccountId,_that.toAccountName,_that.categoryId,_that.categoryName,_that.categoryIcon,_that.note);case _:
  return null;

}
}

}

/// @nodoc


class _TransactionDetails extends TransactionDetails {
  const _TransactionDetails({required this.id, required this.type, required this.amount, required this.date, required this.accountId, required this.accountName, this.toAccountId, this.toAccountName, this.categoryId, this.categoryName, this.categoryIcon, this.note}): super._();
  

@override final  String id;
@override final  TransactionType type;
@override final  int amount;
@override final  DateTime date;
@override final  String accountId;
@override final  String accountName;
@override final  String? toAccountId;
@override final  String? toAccountName;
@override final  String? categoryId;
@override final  String? categoryName;
@override final  String? categoryIcon;
@override final  String? note;

/// Create a copy of TransactionDetails
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TransactionDetailsCopyWith<_TransactionDetails> get copyWith => __$TransactionDetailsCopyWithImpl<_TransactionDetails>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _TransactionDetails&&(identical(other.id, id) || other.id == id)&&(identical(other.type, type) || other.type == type)&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.date, date) || other.date == date)&&(identical(other.accountId, accountId) || other.accountId == accountId)&&(identical(other.accountName, accountName) || other.accountName == accountName)&&(identical(other.toAccountId, toAccountId) || other.toAccountId == toAccountId)&&(identical(other.toAccountName, toAccountName) || other.toAccountName == toAccountName)&&(identical(other.categoryId, categoryId) || other.categoryId == categoryId)&&(identical(other.categoryName, categoryName) || other.categoryName == categoryName)&&(identical(other.categoryIcon, categoryIcon) || other.categoryIcon == categoryIcon)&&(identical(other.note, note) || other.note == note));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,type,amount,date,accountId,accountName,toAccountId,toAccountName,categoryId,categoryName,categoryIcon,note);
}

@override
String toString() {
    return 'TransactionDetails(id: $id, type: $type, amount: $amount, date: $date, accountId: $accountId, accountName: $accountName, toAccountId: $toAccountId, toAccountName: $toAccountName, categoryId: $categoryId, categoryName: $categoryName, categoryIcon: $categoryIcon, note: $note)';
}


}

/// @nodoc
abstract mixin class _$TransactionDetailsCopyWith<$Res> implements $TransactionDetailsCopyWith<$Res> {
  factory _$TransactionDetailsCopyWith(_TransactionDetails value, $Res Function(_TransactionDetails) _then) = __$TransactionDetailsCopyWithImpl;
@override @useResult
$Res call({
 String id, TransactionType type, int amount, DateTime date, String accountId, String accountName, String? toAccountId, String? toAccountName, String? categoryId, String? categoryName, String? categoryIcon, String? note
});




}
/// @nodoc
class __$TransactionDetailsCopyWithImpl<$Res>
    implements _$TransactionDetailsCopyWith<$Res> {
  __$TransactionDetailsCopyWithImpl(this._self, this._then);

  final _TransactionDetails _self;
  final $Res Function(_TransactionDetails) _then;

/// Create a copy of TransactionDetails
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? type = null,Object? amount = null,Object? date = null,Object? accountId = null,Object? accountName = null,Object? toAccountId = freezed,Object? toAccountName = freezed,Object? categoryId = freezed,Object? categoryName = freezed,Object? categoryIcon = freezed,Object? note = freezed,}) {
  return _then(_TransactionDetails(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as TransactionType,amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as int,date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as DateTime,accountId: null == accountId ? _self.accountId : accountId // ignore: cast_nullable_to_non_nullable
as String,accountName: null == accountName ? _self.accountName : accountName // ignore: cast_nullable_to_non_nullable
as String,toAccountId: freezed == toAccountId ? _self.toAccountId : toAccountId // ignore: cast_nullable_to_non_nullable
as String?,toAccountName: freezed == toAccountName ? _self.toAccountName : toAccountName // ignore: cast_nullable_to_non_nullable
as String?,categoryId: freezed == categoryId ? _self.categoryId : categoryId // ignore: cast_nullable_to_non_nullable
as String?,categoryName: freezed == categoryName ? _self.categoryName : categoryName // ignore: cast_nullable_to_non_nullable
as String?,categoryIcon: freezed == categoryIcon ? _self.categoryIcon : categoryIcon // ignore: cast_nullable_to_non_nullable
as String?,note: freezed == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

/// @nodoc
mixin _$TransactionDay {

/// Tanggal (pukul 00:00 lokal).
 DateTime get date; List<TransactionDetails> get items;
/// Create a copy of TransactionDay
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TransactionDayCopyWith<TransactionDay> get copyWith => _$TransactionDayCopyWithImpl<TransactionDay>(this as TransactionDay, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as TransactionDay;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TransactionDay&&(identical(other.date, _this.date) || other.date == _this.date)&&const DeepCollectionEquality().equals(other.items, _this.items));
}


@override
int get hashCode {
  final _this = this as TransactionDay;
  return Object.hash(runtimeType,_this.date,const DeepCollectionEquality().hash(_this.items));
}

@override
String toString() {
  final _this = this as TransactionDay;
  return 'TransactionDay(date: ${_this.date}, items: ${_this.items})';
}


}

/// @nodoc
abstract mixin class $TransactionDayCopyWith<$Res>  {
  factory $TransactionDayCopyWith(TransactionDay value, $Res Function(TransactionDay) _then) = _$TransactionDayCopyWithImpl;
@useResult
$Res call({
 DateTime date, List<TransactionDetails> items
});




}
/// @nodoc
class _$TransactionDayCopyWithImpl<$Res>
    implements $TransactionDayCopyWith<$Res> {
  _$TransactionDayCopyWithImpl(this._self, this._then);

  final TransactionDay _self;
  final $Res Function(TransactionDay) _then;

/// Create a copy of TransactionDay
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? date = null,Object? items = null,}) {
  return _then(TransactionDay(
date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as DateTime,items: null == items ? _self.items : items // ignore: cast_nullable_to_non_nullable
as List<TransactionDetails>,
  ));
}

}


/// Adds pattern-matching-related methods to [TransactionDay].
extension TransactionDayPatterns on TransactionDay {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TransactionDay value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TransactionDay() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TransactionDay value)  $default,){
final _that = this;
switch (_that) {
case _TransactionDay():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TransactionDay value)?  $default,){
final _that = this;
switch (_that) {
case _TransactionDay() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( DateTime date,  List<TransactionDetails> items)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TransactionDay() when $default != null:
return $default(_that.date,_that.items);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( DateTime date,  List<TransactionDetails> items)  $default,) {final _that = this;
switch (_that) {
case _TransactionDay():
return $default(_that.date,_that.items);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( DateTime date,  List<TransactionDetails> items)?  $default,) {final _that = this;
switch (_that) {
case _TransactionDay() when $default != null:
return $default(_that.date,_that.items);case _:
  return null;

}
}

}

/// @nodoc


class _TransactionDay extends TransactionDay {
  const _TransactionDay({required this.date, required  List<TransactionDetails> items}): _items = items,super._();
  

/// Tanggal (pukul 00:00 lokal).
@override final  DateTime date;
 final  List<TransactionDetails> _items;
@override List<TransactionDetails> get items {
  if (_items is EqualUnmodifiableListView) return _items;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_items);
}


/// Create a copy of TransactionDay
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TransactionDayCopyWith<_TransactionDay> get copyWith => __$TransactionDayCopyWithImpl<_TransactionDay>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _TransactionDay&&(identical(other.date, date) || other.date == date)&&const DeepCollectionEquality().equals(other.items, _items));
}


@override
int get hashCode {
    return Object.hash(runtimeType,date,const DeepCollectionEquality().hash(_items));
}

@override
String toString() {
    return 'TransactionDay(date: $date, items: $items)';
}


}

/// @nodoc
abstract mixin class _$TransactionDayCopyWith<$Res> implements $TransactionDayCopyWith<$Res> {
  factory _$TransactionDayCopyWith(_TransactionDay value, $Res Function(_TransactionDay) _then) = __$TransactionDayCopyWithImpl;
@override @useResult
$Res call({
 DateTime date, List<TransactionDetails> items
});




}
/// @nodoc
class __$TransactionDayCopyWithImpl<$Res>
    implements _$TransactionDayCopyWith<$Res> {
  __$TransactionDayCopyWithImpl(this._self, this._then);

  final _TransactionDay _self;
  final $Res Function(_TransactionDay) _then;

/// Create a copy of TransactionDay
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? date = null,Object? items = null,}) {
  return _then(_TransactionDay(
date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as DateTime,items: null == items ? _self._items : items // ignore: cast_nullable_to_non_nullable
as List<TransactionDetails>,
  ));
}


}

// dart format on
