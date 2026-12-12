// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'budget.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$Budget {

 String get id; MonthRange get month; String? get categoryId; String? get categoryName; String? get categoryIcon;/// `true` jika kategorinya sudah dihapus (budget tetap tampil).
 bool get categoryDeleted; int get limit;/// Σ pengeluaran bulan itu (untuk kategori ini, atau semua kategori
/// jika budget total).
 int get spent;
/// Create a copy of Budget
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BudgetCopyWith<Budget> get copyWith => _$BudgetCopyWithImpl<Budget>(this as Budget, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as Budget;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Budget&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.month, _this.month) || other.month == _this.month)&&(identical(other.categoryId, _this.categoryId) || other.categoryId == _this.categoryId)&&(identical(other.categoryName, _this.categoryName) || other.categoryName == _this.categoryName)&&(identical(other.categoryIcon, _this.categoryIcon) || other.categoryIcon == _this.categoryIcon)&&(identical(other.categoryDeleted, _this.categoryDeleted) || other.categoryDeleted == _this.categoryDeleted)&&(identical(other.limit, _this.limit) || other.limit == _this.limit)&&(identical(other.spent, _this.spent) || other.spent == _this.spent));
}


@override
int get hashCode {
  final _this = this as Budget;
  return Object.hash(runtimeType,_this.id,_this.month,_this.categoryId,_this.categoryName,_this.categoryIcon,_this.categoryDeleted,_this.limit,_this.spent);
}

@override
String toString() {
  final _this = this as Budget;
  return 'Budget(id: ${_this.id}, month: ${_this.month}, categoryId: ${_this.categoryId}, categoryName: ${_this.categoryName}, categoryIcon: ${_this.categoryIcon}, categoryDeleted: ${_this.categoryDeleted}, limit: ${_this.limit}, spent: ${_this.spent})';
}


}

/// @nodoc
abstract mixin class $BudgetCopyWith<$Res>  {
  factory $BudgetCopyWith(Budget value, $Res Function(Budget) _then) = _$BudgetCopyWithImpl;
@useResult
$Res call({
 String id, MonthRange month, String? categoryId, String? categoryName, String? categoryIcon, bool categoryDeleted, int limit, int spent
});




}
/// @nodoc
class _$BudgetCopyWithImpl<$Res>
    implements $BudgetCopyWith<$Res> {
  _$BudgetCopyWithImpl(this._self, this._then);

  final Budget _self;
  final $Res Function(Budget) _then;

/// Create a copy of Budget
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? month = null,Object? categoryId = freezed,Object? categoryName = freezed,Object? categoryIcon = freezed,Object? categoryDeleted = null,Object? limit = null,Object? spent = null,}) {
  return _then(Budget(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,month: null == month ? _self.month : month // ignore: cast_nullable_to_non_nullable
as MonthRange,categoryId: freezed == categoryId ? _self.categoryId : categoryId // ignore: cast_nullable_to_non_nullable
as String?,categoryName: freezed == categoryName ? _self.categoryName : categoryName // ignore: cast_nullable_to_non_nullable
as String?,categoryIcon: freezed == categoryIcon ? _self.categoryIcon : categoryIcon // ignore: cast_nullable_to_non_nullable
as String?,categoryDeleted: null == categoryDeleted ? _self.categoryDeleted : categoryDeleted // ignore: cast_nullable_to_non_nullable
as bool,limit: null == limit ? _self.limit : limit // ignore: cast_nullable_to_non_nullable
as int,spent: null == spent ? _self.spent : spent // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [Budget].
extension BudgetPatterns on Budget {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Budget value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Budget() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Budget value)  $default,){
final _that = this;
switch (_that) {
case _Budget():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Budget value)?  $default,){
final _that = this;
switch (_that) {
case _Budget() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  MonthRange month,  String? categoryId,  String? categoryName,  String? categoryIcon,  bool categoryDeleted,  int limit,  int spent)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Budget() when $default != null:
return $default(_that.id,_that.month,_that.categoryId,_that.categoryName,_that.categoryIcon,_that.categoryDeleted,_that.limit,_that.spent);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  MonthRange month,  String? categoryId,  String? categoryName,  String? categoryIcon,  bool categoryDeleted,  int limit,  int spent)  $default,) {final _that = this;
switch (_that) {
case _Budget():
return $default(_that.id,_that.month,_that.categoryId,_that.categoryName,_that.categoryIcon,_that.categoryDeleted,_that.limit,_that.spent);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  MonthRange month,  String? categoryId,  String? categoryName,  String? categoryIcon,  bool categoryDeleted,  int limit,  int spent)?  $default,) {final _that = this;
switch (_that) {
case _Budget() when $default != null:
return $default(_that.id,_that.month,_that.categoryId,_that.categoryName,_that.categoryIcon,_that.categoryDeleted,_that.limit,_that.spent);case _:
  return null;

}
}

}

/// @nodoc


class _Budget extends Budget {
  const _Budget({required this.id, required this.month, this.categoryId, this.categoryName, this.categoryIcon, this.categoryDeleted = false, required this.limit, required this.spent}): super._();
  

@override final  String id;
@override final  MonthRange month;
@override final  String? categoryId;
@override final  String? categoryName;
@override final  String? categoryIcon;
/// `true` jika kategorinya sudah dihapus (budget tetap tampil).
@override@JsonKey() final  bool categoryDeleted;
@override final  int limit;
/// Σ pengeluaran bulan itu (untuk kategori ini, atau semua kategori
/// jika budget total).
@override final  int spent;

/// Create a copy of Budget
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BudgetCopyWith<_Budget> get copyWith => __$BudgetCopyWithImpl<_Budget>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Budget&&(identical(other.id, id) || other.id == id)&&(identical(other.month, month) || other.month == month)&&(identical(other.categoryId, categoryId) || other.categoryId == categoryId)&&(identical(other.categoryName, categoryName) || other.categoryName == categoryName)&&(identical(other.categoryIcon, categoryIcon) || other.categoryIcon == categoryIcon)&&(identical(other.categoryDeleted, categoryDeleted) || other.categoryDeleted == categoryDeleted)&&(identical(other.limit, limit) || other.limit == limit)&&(identical(other.spent, spent) || other.spent == spent));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,month,categoryId,categoryName,categoryIcon,categoryDeleted,limit,spent);
}

@override
String toString() {
    return 'Budget(id: $id, month: $month, categoryId: $categoryId, categoryName: $categoryName, categoryIcon: $categoryIcon, categoryDeleted: $categoryDeleted, limit: $limit, spent: $spent)';
}


}

/// @nodoc
abstract mixin class _$BudgetCopyWith<$Res> implements $BudgetCopyWith<$Res> {
  factory _$BudgetCopyWith(_Budget value, $Res Function(_Budget) _then) = __$BudgetCopyWithImpl;
@override @useResult
$Res call({
 String id, MonthRange month, String? categoryId, String? categoryName, String? categoryIcon, bool categoryDeleted, int limit, int spent
});




}
/// @nodoc
class __$BudgetCopyWithImpl<$Res>
    implements _$BudgetCopyWith<$Res> {
  __$BudgetCopyWithImpl(this._self, this._then);

  final _Budget _self;
  final $Res Function(_Budget) _then;

/// Create a copy of Budget
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? month = null,Object? categoryId = freezed,Object? categoryName = freezed,Object? categoryIcon = freezed,Object? categoryDeleted = null,Object? limit = null,Object? spent = null,}) {
  return _then(_Budget(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,month: null == month ? _self.month : month // ignore: cast_nullable_to_non_nullable
as MonthRange,categoryId: freezed == categoryId ? _self.categoryId : categoryId // ignore: cast_nullable_to_non_nullable
as String?,categoryName: freezed == categoryName ? _self.categoryName : categoryName // ignore: cast_nullable_to_non_nullable
as String?,categoryIcon: freezed == categoryIcon ? _self.categoryIcon : categoryIcon // ignore: cast_nullable_to_non_nullable
as String?,categoryDeleted: null == categoryDeleted ? _self.categoryDeleted : categoryDeleted // ignore: cast_nullable_to_non_nullable
as bool,limit: null == limit ? _self.limit : limit // ignore: cast_nullable_to_non_nullable
as int,spent: null == spent ? _self.spent : spent // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc
mixin _$MonthlyBudget {

 Budget? get total; List<Budget> get categories;
/// Create a copy of MonthlyBudget
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MonthlyBudgetCopyWith<MonthlyBudget> get copyWith => _$MonthlyBudgetCopyWithImpl<MonthlyBudget>(this as MonthlyBudget, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as MonthlyBudget;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MonthlyBudget&&(identical(other.total, _this.total) || other.total == _this.total)&&const DeepCollectionEquality().equals(other.categories, _this.categories));
}


@override
int get hashCode {
  final _this = this as MonthlyBudget;
  return Object.hash(runtimeType,_this.total,const DeepCollectionEquality().hash(_this.categories));
}

@override
String toString() {
  final _this = this as MonthlyBudget;
  return 'MonthlyBudget(total: ${_this.total}, categories: ${_this.categories})';
}


}

/// @nodoc
abstract mixin class $MonthlyBudgetCopyWith<$Res>  {
  factory $MonthlyBudgetCopyWith(MonthlyBudget value, $Res Function(MonthlyBudget) _then) = _$MonthlyBudgetCopyWithImpl;
@useResult
$Res call({
 Budget? total, List<Budget> categories
});


$BudgetCopyWith<$Res>? get total;

}
/// @nodoc
class _$MonthlyBudgetCopyWithImpl<$Res>
    implements $MonthlyBudgetCopyWith<$Res> {
  _$MonthlyBudgetCopyWithImpl(this._self, this._then);

  final MonthlyBudget _self;
  final $Res Function(MonthlyBudget) _then;

/// Create a copy of MonthlyBudget
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? total = freezed,Object? categories = null,}) {
  return _then(MonthlyBudget(
total: freezed == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as Budget?,categories: null == categories ? _self.categories : categories // ignore: cast_nullable_to_non_nullable
as List<Budget>,
  ));
}
/// Create a copy of MonthlyBudget
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$BudgetCopyWith<$Res>? get total {
    if (_self.total == null) {
    return null;
  }

  return $BudgetCopyWith<$Res>(_self.total!, (value) {
    return _then(_self.copyWith(total: value));
  });
}
}


/// Adds pattern-matching-related methods to [MonthlyBudget].
extension MonthlyBudgetPatterns on MonthlyBudget {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MonthlyBudget value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MonthlyBudget() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MonthlyBudget value)  $default,){
final _that = this;
switch (_that) {
case _MonthlyBudget():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MonthlyBudget value)?  $default,){
final _that = this;
switch (_that) {
case _MonthlyBudget() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( Budget? total,  List<Budget> categories)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MonthlyBudget() when $default != null:
return $default(_that.total,_that.categories);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( Budget? total,  List<Budget> categories)  $default,) {final _that = this;
switch (_that) {
case _MonthlyBudget():
return $default(_that.total,_that.categories);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( Budget? total,  List<Budget> categories)?  $default,) {final _that = this;
switch (_that) {
case _MonthlyBudget() when $default != null:
return $default(_that.total,_that.categories);case _:
  return null;

}
}

}

/// @nodoc


class _MonthlyBudget extends MonthlyBudget {
  const _MonthlyBudget({this.total,  List<Budget> categories = const <Budget>[]}): _categories = categories,super._();
  

@override final  Budget? total;
 final  List<Budget> _categories;
@override@JsonKey() List<Budget> get categories {
  if (_categories is EqualUnmodifiableListView) return _categories;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_categories);
}


/// Create a copy of MonthlyBudget
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MonthlyBudgetCopyWith<_MonthlyBudget> get copyWith => __$MonthlyBudgetCopyWithImpl<_MonthlyBudget>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _MonthlyBudget&&(identical(other.total, total) || other.total == total)&&const DeepCollectionEquality().equals(other.categories, _categories));
}


@override
int get hashCode {
    return Object.hash(runtimeType,total,const DeepCollectionEquality().hash(_categories));
}

@override
String toString() {
    return 'MonthlyBudget(total: $total, categories: $categories)';
}


}

/// @nodoc
abstract mixin class _$MonthlyBudgetCopyWith<$Res> implements $MonthlyBudgetCopyWith<$Res> {
  factory _$MonthlyBudgetCopyWith(_MonthlyBudget value, $Res Function(_MonthlyBudget) _then) = __$MonthlyBudgetCopyWithImpl;
@override @useResult
$Res call({
 Budget? total, List<Budget> categories
});


@override $BudgetCopyWith<$Res>? get total;

}
/// @nodoc
class __$MonthlyBudgetCopyWithImpl<$Res>
    implements _$MonthlyBudgetCopyWith<$Res> {
  __$MonthlyBudgetCopyWithImpl(this._self, this._then);

  final _MonthlyBudget _self;
  final $Res Function(_MonthlyBudget) _then;

/// Create a copy of MonthlyBudget
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? total = freezed,Object? categories = null,}) {
  return _then(_MonthlyBudget(
total: freezed == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as Budget?,categories: null == categories ? _self._categories : categories // ignore: cast_nullable_to_non_nullable
as List<Budget>,
  ));
}

/// Create a copy of MonthlyBudget
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$BudgetCopyWith<$Res>? get total {
    if (_self.total == null) {
    return null;
  }

  return $BudgetCopyWith<$Res>(_self.total!, (value) {
    return _then(_self.copyWith(total: value));
  });
}
}

/// @nodoc
mixin _$BudgetDraft {

 MonthRange get month;/// null = budget total.
 String? get categoryId; int get amount;
/// Create a copy of BudgetDraft
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BudgetDraftCopyWith<BudgetDraft> get copyWith => _$BudgetDraftCopyWithImpl<BudgetDraft>(this as BudgetDraft, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as BudgetDraft;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BudgetDraft&&(identical(other.month, _this.month) || other.month == _this.month)&&(identical(other.categoryId, _this.categoryId) || other.categoryId == _this.categoryId)&&(identical(other.amount, _this.amount) || other.amount == _this.amount));
}


@override
int get hashCode {
  final _this = this as BudgetDraft;
  return Object.hash(runtimeType,_this.month,_this.categoryId,_this.amount);
}

@override
String toString() {
  final _this = this as BudgetDraft;
  return 'BudgetDraft(month: ${_this.month}, categoryId: ${_this.categoryId}, amount: ${_this.amount})';
}


}

/// @nodoc
abstract mixin class $BudgetDraftCopyWith<$Res>  {
  factory $BudgetDraftCopyWith(BudgetDraft value, $Res Function(BudgetDraft) _then) = _$BudgetDraftCopyWithImpl;
@useResult
$Res call({
 MonthRange month, String? categoryId, int amount
});




}
/// @nodoc
class _$BudgetDraftCopyWithImpl<$Res>
    implements $BudgetDraftCopyWith<$Res> {
  _$BudgetDraftCopyWithImpl(this._self, this._then);

  final BudgetDraft _self;
  final $Res Function(BudgetDraft) _then;

/// Create a copy of BudgetDraft
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? month = null,Object? categoryId = freezed,Object? amount = null,}) {
  return _then(BudgetDraft(
month: null == month ? _self.month : month // ignore: cast_nullable_to_non_nullable
as MonthRange,categoryId: freezed == categoryId ? _self.categoryId : categoryId // ignore: cast_nullable_to_non_nullable
as String?,amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [BudgetDraft].
extension BudgetDraftPatterns on BudgetDraft {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BudgetDraft value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BudgetDraft() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BudgetDraft value)  $default,){
final _that = this;
switch (_that) {
case _BudgetDraft():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BudgetDraft value)?  $default,){
final _that = this;
switch (_that) {
case _BudgetDraft() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( MonthRange month,  String? categoryId,  int amount)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BudgetDraft() when $default != null:
return $default(_that.month,_that.categoryId,_that.amount);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( MonthRange month,  String? categoryId,  int amount)  $default,) {final _that = this;
switch (_that) {
case _BudgetDraft():
return $default(_that.month,_that.categoryId,_that.amount);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( MonthRange month,  String? categoryId,  int amount)?  $default,) {final _that = this;
switch (_that) {
case _BudgetDraft() when $default != null:
return $default(_that.month,_that.categoryId,_that.amount);case _:
  return null;

}
}

}

/// @nodoc


class _BudgetDraft extends BudgetDraft {
  const _BudgetDraft({required this.month, this.categoryId, required this.amount}): super._();
  

@override final  MonthRange month;
/// null = budget total.
@override final  String? categoryId;
@override final  int amount;

/// Create a copy of BudgetDraft
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BudgetDraftCopyWith<_BudgetDraft> get copyWith => __$BudgetDraftCopyWithImpl<_BudgetDraft>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _BudgetDraft&&(identical(other.month, month) || other.month == month)&&(identical(other.categoryId, categoryId) || other.categoryId == categoryId)&&(identical(other.amount, amount) || other.amount == amount));
}


@override
int get hashCode {
    return Object.hash(runtimeType,month,categoryId,amount);
}

@override
String toString() {
    return 'BudgetDraft(month: $month, categoryId: $categoryId, amount: $amount)';
}


}

/// @nodoc
abstract mixin class _$BudgetDraftCopyWith<$Res> implements $BudgetDraftCopyWith<$Res> {
  factory _$BudgetDraftCopyWith(_BudgetDraft value, $Res Function(_BudgetDraft) _then) = __$BudgetDraftCopyWithImpl;
@override @useResult
$Res call({
 MonthRange month, String? categoryId, int amount
});




}
/// @nodoc
class __$BudgetDraftCopyWithImpl<$Res>
    implements _$BudgetDraftCopyWith<$Res> {
  __$BudgetDraftCopyWithImpl(this._self, this._then);

  final _BudgetDraft _self;
  final $Res Function(_BudgetDraft) _then;

/// Create a copy of BudgetDraft
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? month = null,Object? categoryId = freezed,Object? amount = null,}) {
  return _then(_BudgetDraft(
month: null == month ? _self.month : month // ignore: cast_nullable_to_non_nullable
as MonthRange,categoryId: freezed == categoryId ? _self.categoryId : categoryId // ignore: cast_nullable_to_non_nullable
as String?,amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
