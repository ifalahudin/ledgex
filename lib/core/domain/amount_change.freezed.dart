// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'amount_change.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$AmountChange {

 int get current; int get previous;
/// Create a copy of AmountChange
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AmountChangeCopyWith<AmountChange> get copyWith => _$AmountChangeCopyWithImpl<AmountChange>(this as AmountChange, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as AmountChange;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AmountChange&&(identical(other.current, _this.current) || other.current == _this.current)&&(identical(other.previous, _this.previous) || other.previous == _this.previous));
}


@override
int get hashCode {
  final _this = this as AmountChange;
  return Object.hash(runtimeType,_this.current,_this.previous);
}

@override
String toString() {
  final _this = this as AmountChange;
  return 'AmountChange(current: ${_this.current}, previous: ${_this.previous})';
}


}

/// @nodoc
abstract mixin class $AmountChangeCopyWith<$Res>  {
  factory $AmountChangeCopyWith(AmountChange value, $Res Function(AmountChange) _then) = _$AmountChangeCopyWithImpl;
@useResult
$Res call({
 int current, int previous
});




}
/// @nodoc
class _$AmountChangeCopyWithImpl<$Res>
    implements $AmountChangeCopyWith<$Res> {
  _$AmountChangeCopyWithImpl(this._self, this._then);

  final AmountChange _self;
  final $Res Function(AmountChange) _then;

/// Create a copy of AmountChange
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? current = null,Object? previous = null,}) {
  return _then(AmountChange(
current: null == current ? _self.current : current // ignore: cast_nullable_to_non_nullable
as int,previous: null == previous ? _self.previous : previous // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [AmountChange].
extension AmountChangePatterns on AmountChange {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AmountChange value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AmountChange() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AmountChange value)  $default,){
final _that = this;
switch (_that) {
case _AmountChange():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AmountChange value)?  $default,){
final _that = this;
switch (_that) {
case _AmountChange() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int current,  int previous)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AmountChange() when $default != null:
return $default(_that.current,_that.previous);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int current,  int previous)  $default,) {final _that = this;
switch (_that) {
case _AmountChange():
return $default(_that.current,_that.previous);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int current,  int previous)?  $default,) {final _that = this;
switch (_that) {
case _AmountChange() when $default != null:
return $default(_that.current,_that.previous);case _:
  return null;

}
}

}

/// @nodoc


class _AmountChange extends AmountChange {
  const _AmountChange({required this.current, required this.previous}): super._();
  

@override final  int current;
@override final  int previous;

/// Create a copy of AmountChange
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AmountChangeCopyWith<_AmountChange> get copyWith => __$AmountChangeCopyWithImpl<_AmountChange>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AmountChange&&(identical(other.current, current) || other.current == current)&&(identical(other.previous, previous) || other.previous == previous));
}


@override
int get hashCode {
    return Object.hash(runtimeType,current,previous);
}

@override
String toString() {
    return 'AmountChange(current: $current, previous: $previous)';
}


}

/// @nodoc
abstract mixin class _$AmountChangeCopyWith<$Res> implements $AmountChangeCopyWith<$Res> {
  factory _$AmountChangeCopyWith(_AmountChange value, $Res Function(_AmountChange) _then) = __$AmountChangeCopyWithImpl;
@override @useResult
$Res call({
 int current, int previous
});




}
/// @nodoc
class __$AmountChangeCopyWithImpl<$Res>
    implements _$AmountChangeCopyWith<$Res> {
  __$AmountChangeCopyWithImpl(this._self, this._then);

  final _AmountChange _self;
  final $Res Function(_AmountChange) _then;

/// Create a copy of AmountChange
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? current = null,Object? previous = null,}) {
  return _then(_AmountChange(
current: null == current ? _self.current : current // ignore: cast_nullable_to_non_nullable
as int,previous: null == previous ? _self.previous : previous // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
