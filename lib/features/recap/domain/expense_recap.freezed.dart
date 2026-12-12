// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'expense_recap.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$CategoryChange {

 String? get categoryId; String get name; String get icon; AmountChange get change;
/// Create a copy of CategoryChange
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CategoryChangeCopyWith<CategoryChange> get copyWith => _$CategoryChangeCopyWithImpl<CategoryChange>(this as CategoryChange, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as CategoryChange;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CategoryChange&&(identical(other.categoryId, _this.categoryId) || other.categoryId == _this.categoryId)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.icon, _this.icon) || other.icon == _this.icon)&&(identical(other.change, _this.change) || other.change == _this.change));
}


@override
int get hashCode {
  final _this = this as CategoryChange;
  return Object.hash(runtimeType,_this.categoryId,_this.name,_this.icon,_this.change);
}

@override
String toString() {
  final _this = this as CategoryChange;
  return 'CategoryChange(categoryId: ${_this.categoryId}, name: ${_this.name}, icon: ${_this.icon}, change: ${_this.change})';
}


}

/// @nodoc
abstract mixin class $CategoryChangeCopyWith<$Res>  {
  factory $CategoryChangeCopyWith(CategoryChange value, $Res Function(CategoryChange) _then) = _$CategoryChangeCopyWithImpl;
@useResult
$Res call({
 String? categoryId, String name, String icon, AmountChange change
});


$AmountChangeCopyWith<$Res> get change;

}
/// @nodoc
class _$CategoryChangeCopyWithImpl<$Res>
    implements $CategoryChangeCopyWith<$Res> {
  _$CategoryChangeCopyWithImpl(this._self, this._then);

  final CategoryChange _self;
  final $Res Function(CategoryChange) _then;

/// Create a copy of CategoryChange
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? categoryId = freezed,Object? name = null,Object? icon = null,Object? change = null,}) {
  return _then(CategoryChange(
categoryId: freezed == categoryId ? _self.categoryId : categoryId // ignore: cast_nullable_to_non_nullable
as String?,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,icon: null == icon ? _self.icon : icon // ignore: cast_nullable_to_non_nullable
as String,change: null == change ? _self.change : change // ignore: cast_nullable_to_non_nullable
as AmountChange,
  ));
}
/// Create a copy of CategoryChange
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AmountChangeCopyWith<$Res> get change {
  
  return $AmountChangeCopyWith<$Res>(_self.change, (value) {
    return _then(_self.copyWith(change: value));
  });
}
}


/// Adds pattern-matching-related methods to [CategoryChange].
extension CategoryChangePatterns on CategoryChange {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CategoryChange value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CategoryChange() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CategoryChange value)  $default,){
final _that = this;
switch (_that) {
case _CategoryChange():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CategoryChange value)?  $default,){
final _that = this;
switch (_that) {
case _CategoryChange() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? categoryId,  String name,  String icon,  AmountChange change)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CategoryChange() when $default != null:
return $default(_that.categoryId,_that.name,_that.icon,_that.change);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? categoryId,  String name,  String icon,  AmountChange change)  $default,) {final _that = this;
switch (_that) {
case _CategoryChange():
return $default(_that.categoryId,_that.name,_that.icon,_that.change);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? categoryId,  String name,  String icon,  AmountChange change)?  $default,) {final _that = this;
switch (_that) {
case _CategoryChange() when $default != null:
return $default(_that.categoryId,_that.name,_that.icon,_that.change);case _:
  return null;

}
}

}

/// @nodoc


class _CategoryChange implements CategoryChange {
  const _CategoryChange({this.categoryId, required this.name, required this.icon, required this.change});
  

@override final  String? categoryId;
@override final  String name;
@override final  String icon;
@override final  AmountChange change;

/// Create a copy of CategoryChange
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CategoryChangeCopyWith<_CategoryChange> get copyWith => __$CategoryChangeCopyWithImpl<_CategoryChange>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CategoryChange&&(identical(other.categoryId, categoryId) || other.categoryId == categoryId)&&(identical(other.name, name) || other.name == name)&&(identical(other.icon, icon) || other.icon == icon)&&(identical(other.change, change) || other.change == change));
}


@override
int get hashCode {
    return Object.hash(runtimeType,categoryId,name,icon,change);
}

@override
String toString() {
    return 'CategoryChange(categoryId: $categoryId, name: $name, icon: $icon, change: $change)';
}


}

/// @nodoc
abstract mixin class _$CategoryChangeCopyWith<$Res> implements $CategoryChangeCopyWith<$Res> {
  factory _$CategoryChangeCopyWith(_CategoryChange value, $Res Function(_CategoryChange) _then) = __$CategoryChangeCopyWithImpl;
@override @useResult
$Res call({
 String? categoryId, String name, String icon, AmountChange change
});


@override $AmountChangeCopyWith<$Res> get change;

}
/// @nodoc
class __$CategoryChangeCopyWithImpl<$Res>
    implements _$CategoryChangeCopyWith<$Res> {
  __$CategoryChangeCopyWithImpl(this._self, this._then);

  final _CategoryChange _self;
  final $Res Function(_CategoryChange) _then;

/// Create a copy of CategoryChange
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? categoryId = freezed,Object? name = null,Object? icon = null,Object? change = null,}) {
  return _then(_CategoryChange(
categoryId: freezed == categoryId ? _self.categoryId : categoryId // ignore: cast_nullable_to_non_nullable
as String?,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,icon: null == icon ? _self.icon : icon // ignore: cast_nullable_to_non_nullable
as String,change: null == change ? _self.change : change // ignore: cast_nullable_to_non_nullable
as AmountChange,
  ));
}

/// Create a copy of CategoryChange
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AmountChangeCopyWith<$Res> get change {
  
  return $AmountChangeCopyWith<$Res>(_self.change, (value) {
    return _then(_self.copyWith(change: value));
  });
}
}

/// @nodoc
mixin _$ExpenseRecap {

 AmountChange get total; List<CategoryChange> get categories;
/// Create a copy of ExpenseRecap
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ExpenseRecapCopyWith<ExpenseRecap> get copyWith => _$ExpenseRecapCopyWithImpl<ExpenseRecap>(this as ExpenseRecap, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as ExpenseRecap;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ExpenseRecap&&(identical(other.total, _this.total) || other.total == _this.total)&&const DeepCollectionEquality().equals(other.categories, _this.categories));
}


@override
int get hashCode {
  final _this = this as ExpenseRecap;
  return Object.hash(runtimeType,_this.total,const DeepCollectionEquality().hash(_this.categories));
}

@override
String toString() {
  final _this = this as ExpenseRecap;
  return 'ExpenseRecap(total: ${_this.total}, categories: ${_this.categories})';
}


}

/// @nodoc
abstract mixin class $ExpenseRecapCopyWith<$Res>  {
  factory $ExpenseRecapCopyWith(ExpenseRecap value, $Res Function(ExpenseRecap) _then) = _$ExpenseRecapCopyWithImpl;
@useResult
$Res call({
 AmountChange total, List<CategoryChange> categories
});


$AmountChangeCopyWith<$Res> get total;

}
/// @nodoc
class _$ExpenseRecapCopyWithImpl<$Res>
    implements $ExpenseRecapCopyWith<$Res> {
  _$ExpenseRecapCopyWithImpl(this._self, this._then);

  final ExpenseRecap _self;
  final $Res Function(ExpenseRecap) _then;

/// Create a copy of ExpenseRecap
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? total = null,Object? categories = null,}) {
  return _then(ExpenseRecap(
total: null == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as AmountChange,categories: null == categories ? _self.categories : categories // ignore: cast_nullable_to_non_nullable
as List<CategoryChange>,
  ));
}
/// Create a copy of ExpenseRecap
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AmountChangeCopyWith<$Res> get total {
  
  return $AmountChangeCopyWith<$Res>(_self.total, (value) {
    return _then(_self.copyWith(total: value));
  });
}
}


/// Adds pattern-matching-related methods to [ExpenseRecap].
extension ExpenseRecapPatterns on ExpenseRecap {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ExpenseRecap value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ExpenseRecap() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ExpenseRecap value)  $default,){
final _that = this;
switch (_that) {
case _ExpenseRecap():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ExpenseRecap value)?  $default,){
final _that = this;
switch (_that) {
case _ExpenseRecap() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( AmountChange total,  List<CategoryChange> categories)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ExpenseRecap() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( AmountChange total,  List<CategoryChange> categories)  $default,) {final _that = this;
switch (_that) {
case _ExpenseRecap():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( AmountChange total,  List<CategoryChange> categories)?  $default,) {final _that = this;
switch (_that) {
case _ExpenseRecap() when $default != null:
return $default(_that.total,_that.categories);case _:
  return null;

}
}

}

/// @nodoc


class _ExpenseRecap extends ExpenseRecap {
  const _ExpenseRecap({required this.total,  List<CategoryChange> categories = const <CategoryChange>[]}): _categories = categories,super._();
  

@override final  AmountChange total;
 final  List<CategoryChange> _categories;
@override@JsonKey() List<CategoryChange> get categories {
  if (_categories is EqualUnmodifiableListView) return _categories;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_categories);
}


/// Create a copy of ExpenseRecap
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ExpenseRecapCopyWith<_ExpenseRecap> get copyWith => __$ExpenseRecapCopyWithImpl<_ExpenseRecap>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ExpenseRecap&&(identical(other.total, total) || other.total == total)&&const DeepCollectionEquality().equals(other.categories, _categories));
}


@override
int get hashCode {
    return Object.hash(runtimeType,total,const DeepCollectionEquality().hash(_categories));
}

@override
String toString() {
    return 'ExpenseRecap(total: $total, categories: $categories)';
}


}

/// @nodoc
abstract mixin class _$ExpenseRecapCopyWith<$Res> implements $ExpenseRecapCopyWith<$Res> {
  factory _$ExpenseRecapCopyWith(_ExpenseRecap value, $Res Function(_ExpenseRecap) _then) = __$ExpenseRecapCopyWithImpl;
@override @useResult
$Res call({
 AmountChange total, List<CategoryChange> categories
});


@override $AmountChangeCopyWith<$Res> get total;

}
/// @nodoc
class __$ExpenseRecapCopyWithImpl<$Res>
    implements _$ExpenseRecapCopyWith<$Res> {
  __$ExpenseRecapCopyWithImpl(this._self, this._then);

  final _ExpenseRecap _self;
  final $Res Function(_ExpenseRecap) _then;

/// Create a copy of ExpenseRecap
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? total = null,Object? categories = null,}) {
  return _then(_ExpenseRecap(
total: null == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as AmountChange,categories: null == categories ? _self._categories : categories // ignore: cast_nullable_to_non_nullable
as List<CategoryChange>,
  ));
}

/// Create a copy of ExpenseRecap
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AmountChangeCopyWith<$Res> get total {
  
  return $AmountChangeCopyWith<$Res>(_self.total, (value) {
    return _then(_self.copyWith(total: value));
  });
}
}

// dart format on
