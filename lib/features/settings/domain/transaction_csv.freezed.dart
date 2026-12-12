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

/// @nodoc
mixin _$AccountCsvRow {

 String get id; String get name; AccountType get type;/// Rupiah; boleh 0 atau negatif (utang).
 int get initialBalance;
/// Create a copy of AccountCsvRow
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AccountCsvRowCopyWith<AccountCsvRow> get copyWith => _$AccountCsvRowCopyWithImpl<AccountCsvRow>(this as AccountCsvRow, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as AccountCsvRow;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AccountCsvRow&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.type, _this.type) || other.type == _this.type)&&(identical(other.initialBalance, _this.initialBalance) || other.initialBalance == _this.initialBalance));
}


@override
int get hashCode {
  final _this = this as AccountCsvRow;
  return Object.hash(runtimeType,_this.id,_this.name,_this.type,_this.initialBalance);
}

@override
String toString() {
  final _this = this as AccountCsvRow;
  return 'AccountCsvRow(id: ${_this.id}, name: ${_this.name}, type: ${_this.type}, initialBalance: ${_this.initialBalance})';
}


}

/// @nodoc
abstract mixin class $AccountCsvRowCopyWith<$Res>  {
  factory $AccountCsvRowCopyWith(AccountCsvRow value, $Res Function(AccountCsvRow) _then) = _$AccountCsvRowCopyWithImpl;
@useResult
$Res call({
 String id, String name, AccountType type, int initialBalance
});




}
/// @nodoc
class _$AccountCsvRowCopyWithImpl<$Res>
    implements $AccountCsvRowCopyWith<$Res> {
  _$AccountCsvRowCopyWithImpl(this._self, this._then);

  final AccountCsvRow _self;
  final $Res Function(AccountCsvRow) _then;

/// Create a copy of AccountCsvRow
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? type = null,Object? initialBalance = null,}) {
  return _then(AccountCsvRow(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as AccountType,initialBalance: null == initialBalance ? _self.initialBalance : initialBalance // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [AccountCsvRow].
extension AccountCsvRowPatterns on AccountCsvRow {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AccountCsvRow value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AccountCsvRow() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AccountCsvRow value)  $default,){
final _that = this;
switch (_that) {
case _AccountCsvRow():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AccountCsvRow value)?  $default,){
final _that = this;
switch (_that) {
case _AccountCsvRow() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name,  AccountType type,  int initialBalance)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AccountCsvRow() when $default != null:
return $default(_that.id,_that.name,_that.type,_that.initialBalance);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name,  AccountType type,  int initialBalance)  $default,) {final _that = this;
switch (_that) {
case _AccountCsvRow():
return $default(_that.id,_that.name,_that.type,_that.initialBalance);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name,  AccountType type,  int initialBalance)?  $default,) {final _that = this;
switch (_that) {
case _AccountCsvRow() when $default != null:
return $default(_that.id,_that.name,_that.type,_that.initialBalance);case _:
  return null;

}
}

}

/// @nodoc


class _AccountCsvRow implements AccountCsvRow {
  const _AccountCsvRow({required this.id, required this.name, required this.type, required this.initialBalance});
  

@override final  String id;
@override final  String name;
@override final  AccountType type;
/// Rupiah; boleh 0 atau negatif (utang).
@override final  int initialBalance;

/// Create a copy of AccountCsvRow
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AccountCsvRowCopyWith<_AccountCsvRow> get copyWith => __$AccountCsvRowCopyWithImpl<_AccountCsvRow>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AccountCsvRow&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.type, type) || other.type == type)&&(identical(other.initialBalance, initialBalance) || other.initialBalance == initialBalance));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,name,type,initialBalance);
}

@override
String toString() {
    return 'AccountCsvRow(id: $id, name: $name, type: $type, initialBalance: $initialBalance)';
}


}

/// @nodoc
abstract mixin class _$AccountCsvRowCopyWith<$Res> implements $AccountCsvRowCopyWith<$Res> {
  factory _$AccountCsvRowCopyWith(_AccountCsvRow value, $Res Function(_AccountCsvRow) _then) = __$AccountCsvRowCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, AccountType type, int initialBalance
});




}
/// @nodoc
class __$AccountCsvRowCopyWithImpl<$Res>
    implements _$AccountCsvRowCopyWith<$Res> {
  __$AccountCsvRowCopyWithImpl(this._self, this._then);

  final _AccountCsvRow _self;
  final $Res Function(_AccountCsvRow) _then;

/// Create a copy of AccountCsvRow
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? type = null,Object? initialBalance = null,}) {
  return _then(_AccountCsvRow(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as AccountType,initialBalance: null == initialBalance ? _self.initialBalance : initialBalance // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc
mixin _$CsvBackup {

/// Kosong untuk file versi 1.
 List<AccountCsvRow> get accounts; List<TransactionCsvRow> get transactions;
/// Create a copy of CsvBackup
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CsvBackupCopyWith<CsvBackup> get copyWith => _$CsvBackupCopyWithImpl<CsvBackup>(this as CsvBackup, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as CsvBackup;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CsvBackup&&const DeepCollectionEquality().equals(other.accounts, _this.accounts)&&const DeepCollectionEquality().equals(other.transactions, _this.transactions));
}


@override
int get hashCode {
  final _this = this as CsvBackup;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.accounts),const DeepCollectionEquality().hash(_this.transactions));
}

@override
String toString() {
  final _this = this as CsvBackup;
  return 'CsvBackup(accounts: ${_this.accounts}, transactions: ${_this.transactions})';
}


}

/// @nodoc
abstract mixin class $CsvBackupCopyWith<$Res>  {
  factory $CsvBackupCopyWith(CsvBackup value, $Res Function(CsvBackup) _then) = _$CsvBackupCopyWithImpl;
@useResult
$Res call({
 List<AccountCsvRow> accounts, List<TransactionCsvRow> transactions
});




}
/// @nodoc
class _$CsvBackupCopyWithImpl<$Res>
    implements $CsvBackupCopyWith<$Res> {
  _$CsvBackupCopyWithImpl(this._self, this._then);

  final CsvBackup _self;
  final $Res Function(CsvBackup) _then;

/// Create a copy of CsvBackup
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? accounts = null,Object? transactions = null,}) {
  return _then(CsvBackup(
accounts: null == accounts ? _self.accounts : accounts // ignore: cast_nullable_to_non_nullable
as List<AccountCsvRow>,transactions: null == transactions ? _self.transactions : transactions // ignore: cast_nullable_to_non_nullable
as List<TransactionCsvRow>,
  ));
}

}


/// Adds pattern-matching-related methods to [CsvBackup].
extension CsvBackupPatterns on CsvBackup {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CsvBackup value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CsvBackup() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CsvBackup value)  $default,){
final _that = this;
switch (_that) {
case _CsvBackup():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CsvBackup value)?  $default,){
final _that = this;
switch (_that) {
case _CsvBackup() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<AccountCsvRow> accounts,  List<TransactionCsvRow> transactions)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CsvBackup() when $default != null:
return $default(_that.accounts,_that.transactions);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<AccountCsvRow> accounts,  List<TransactionCsvRow> transactions)  $default,) {final _that = this;
switch (_that) {
case _CsvBackup():
return $default(_that.accounts,_that.transactions);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<AccountCsvRow> accounts,  List<TransactionCsvRow> transactions)?  $default,) {final _that = this;
switch (_that) {
case _CsvBackup() when $default != null:
return $default(_that.accounts,_that.transactions);case _:
  return null;

}
}

}

/// @nodoc


class _CsvBackup implements CsvBackup {
  const _CsvBackup({ List<AccountCsvRow> accounts = const <AccountCsvRow>[],  List<TransactionCsvRow> transactions = const <TransactionCsvRow>[]}): _accounts = accounts,_transactions = transactions;
  

/// Kosong untuk file versi 1.
 final  List<AccountCsvRow> _accounts;
/// Kosong untuk file versi 1.
@override@JsonKey() List<AccountCsvRow> get accounts {
  if (_accounts is EqualUnmodifiableListView) return _accounts;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_accounts);
}

 final  List<TransactionCsvRow> _transactions;
@override@JsonKey() List<TransactionCsvRow> get transactions {
  if (_transactions is EqualUnmodifiableListView) return _transactions;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_transactions);
}


/// Create a copy of CsvBackup
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CsvBackupCopyWith<_CsvBackup> get copyWith => __$CsvBackupCopyWithImpl<_CsvBackup>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CsvBackup&&const DeepCollectionEquality().equals(other.accounts, _accounts)&&const DeepCollectionEquality().equals(other.transactions, _transactions));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_accounts),const DeepCollectionEquality().hash(_transactions));
}

@override
String toString() {
    return 'CsvBackup(accounts: $accounts, transactions: $transactions)';
}


}

/// @nodoc
abstract mixin class _$CsvBackupCopyWith<$Res> implements $CsvBackupCopyWith<$Res> {
  factory _$CsvBackupCopyWith(_CsvBackup value, $Res Function(_CsvBackup) _then) = __$CsvBackupCopyWithImpl;
@override @useResult
$Res call({
 List<AccountCsvRow> accounts, List<TransactionCsvRow> transactions
});




}
/// @nodoc
class __$CsvBackupCopyWithImpl<$Res>
    implements _$CsvBackupCopyWith<$Res> {
  __$CsvBackupCopyWithImpl(this._self, this._then);

  final _CsvBackup _self;
  final $Res Function(_CsvBackup) _then;

/// Create a copy of CsvBackup
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? accounts = null,Object? transactions = null,}) {
  return _then(_CsvBackup(
accounts: null == accounts ? _self._accounts : accounts // ignore: cast_nullable_to_non_nullable
as List<AccountCsvRow>,transactions: null == transactions ? _self._transactions : transactions // ignore: cast_nullable_to_non_nullable
as List<TransactionCsvRow>,
  ));
}


}

// dart format on
