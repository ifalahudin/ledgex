// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'monthly_summary.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$CategoryTotal {

 String? get categoryId; String get name; String get icon; int get amount;/// `true` untuk baris gabungan "kategori lain" hasil [foldCategoryTotals].
 bool get isOther;/// Jumlah kategori yang digabung (hanya untuk [isOther]).
 int get otherCount;
/// Create a copy of CategoryTotal
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CategoryTotalCopyWith<CategoryTotal> get copyWith => _$CategoryTotalCopyWithImpl<CategoryTotal>(this as CategoryTotal, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as CategoryTotal;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CategoryTotal&&(identical(other.categoryId, _this.categoryId) || other.categoryId == _this.categoryId)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.icon, _this.icon) || other.icon == _this.icon)&&(identical(other.amount, _this.amount) || other.amount == _this.amount)&&(identical(other.isOther, _this.isOther) || other.isOther == _this.isOther)&&(identical(other.otherCount, _this.otherCount) || other.otherCount == _this.otherCount));
}


@override
int get hashCode {
  final _this = this as CategoryTotal;
  return Object.hash(runtimeType,_this.categoryId,_this.name,_this.icon,_this.amount,_this.isOther,_this.otherCount);
}

@override
String toString() {
  final _this = this as CategoryTotal;
  return 'CategoryTotal(categoryId: ${_this.categoryId}, name: ${_this.name}, icon: ${_this.icon}, amount: ${_this.amount}, isOther: ${_this.isOther}, otherCount: ${_this.otherCount})';
}


}

/// @nodoc
abstract mixin class $CategoryTotalCopyWith<$Res>  {
  factory $CategoryTotalCopyWith(CategoryTotal value, $Res Function(CategoryTotal) _then) = _$CategoryTotalCopyWithImpl;
@useResult
$Res call({
 String? categoryId, String name, String icon, int amount, bool isOther, int otherCount
});




}
/// @nodoc
class _$CategoryTotalCopyWithImpl<$Res>
    implements $CategoryTotalCopyWith<$Res> {
  _$CategoryTotalCopyWithImpl(this._self, this._then);

  final CategoryTotal _self;
  final $Res Function(CategoryTotal) _then;

/// Create a copy of CategoryTotal
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? categoryId = freezed,Object? name = null,Object? icon = null,Object? amount = null,Object? isOther = null,Object? otherCount = null,}) {
  return _then(CategoryTotal(
categoryId: freezed == categoryId ? _self.categoryId : categoryId // ignore: cast_nullable_to_non_nullable
as String?,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,icon: null == icon ? _self.icon : icon // ignore: cast_nullable_to_non_nullable
as String,amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as int,isOther: null == isOther ? _self.isOther : isOther // ignore: cast_nullable_to_non_nullable
as bool,otherCount: null == otherCount ? _self.otherCount : otherCount // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [CategoryTotal].
extension CategoryTotalPatterns on CategoryTotal {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CategoryTotal value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CategoryTotal() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CategoryTotal value)  $default,){
final _that = this;
switch (_that) {
case _CategoryTotal():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CategoryTotal value)?  $default,){
final _that = this;
switch (_that) {
case _CategoryTotal() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? categoryId,  String name,  String icon,  int amount,  bool isOther,  int otherCount)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CategoryTotal() when $default != null:
return $default(_that.categoryId,_that.name,_that.icon,_that.amount,_that.isOther,_that.otherCount);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? categoryId,  String name,  String icon,  int amount,  bool isOther,  int otherCount)  $default,) {final _that = this;
switch (_that) {
case _CategoryTotal():
return $default(_that.categoryId,_that.name,_that.icon,_that.amount,_that.isOther,_that.otherCount);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? categoryId,  String name,  String icon,  int amount,  bool isOther,  int otherCount)?  $default,) {final _that = this;
switch (_that) {
case _CategoryTotal() when $default != null:
return $default(_that.categoryId,_that.name,_that.icon,_that.amount,_that.isOther,_that.otherCount);case _:
  return null;

}
}

}

/// @nodoc


class _CategoryTotal implements CategoryTotal {
  const _CategoryTotal({this.categoryId, required this.name, required this.icon, required this.amount, this.isOther = false, this.otherCount = 0});
  

@override final  String? categoryId;
@override final  String name;
@override final  String icon;
@override final  int amount;
/// `true` untuk baris gabungan "kategori lain" hasil [foldCategoryTotals].
@override@JsonKey() final  bool isOther;
/// Jumlah kategori yang digabung (hanya untuk [isOther]).
@override@JsonKey() final  int otherCount;

/// Create a copy of CategoryTotal
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CategoryTotalCopyWith<_CategoryTotal> get copyWith => __$CategoryTotalCopyWithImpl<_CategoryTotal>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CategoryTotal&&(identical(other.categoryId, categoryId) || other.categoryId == categoryId)&&(identical(other.name, name) || other.name == name)&&(identical(other.icon, icon) || other.icon == icon)&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.isOther, isOther) || other.isOther == isOther)&&(identical(other.otherCount, otherCount) || other.otherCount == otherCount));
}


@override
int get hashCode {
    return Object.hash(runtimeType,categoryId,name,icon,amount,isOther,otherCount);
}

@override
String toString() {
    return 'CategoryTotal(categoryId: $categoryId, name: $name, icon: $icon, amount: $amount, isOther: $isOther, otherCount: $otherCount)';
}


}

/// @nodoc
abstract mixin class _$CategoryTotalCopyWith<$Res> implements $CategoryTotalCopyWith<$Res> {
  factory _$CategoryTotalCopyWith(_CategoryTotal value, $Res Function(_CategoryTotal) _then) = __$CategoryTotalCopyWithImpl;
@override @useResult
$Res call({
 String? categoryId, String name, String icon, int amount, bool isOther, int otherCount
});




}
/// @nodoc
class __$CategoryTotalCopyWithImpl<$Res>
    implements _$CategoryTotalCopyWith<$Res> {
  __$CategoryTotalCopyWithImpl(this._self, this._then);

  final _CategoryTotal _self;
  final $Res Function(_CategoryTotal) _then;

/// Create a copy of CategoryTotal
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? categoryId = freezed,Object? name = null,Object? icon = null,Object? amount = null,Object? isOther = null,Object? otherCount = null,}) {
  return _then(_CategoryTotal(
categoryId: freezed == categoryId ? _self.categoryId : categoryId // ignore: cast_nullable_to_non_nullable
as String?,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,icon: null == icon ? _self.icon : icon // ignore: cast_nullable_to_non_nullable
as String,amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as int,isOther: null == isOther ? _self.isOther : isOther // ignore: cast_nullable_to_non_nullable
as bool,otherCount: null == otherCount ? _self.otherCount : otherCount // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc
mixin _$MonthlySummary {

 int get income; int get expense;/// Urut dari nominal terbesar.
 List<CategoryTotal> get expenseByCategory;/// Urut dari nominal terbesar.
 List<CategoryTotal> get incomeByCategory;
/// Create a copy of MonthlySummary
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MonthlySummaryCopyWith<MonthlySummary> get copyWith => _$MonthlySummaryCopyWithImpl<MonthlySummary>(this as MonthlySummary, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as MonthlySummary;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MonthlySummary&&(identical(other.income, _this.income) || other.income == _this.income)&&(identical(other.expense, _this.expense) || other.expense == _this.expense)&&const DeepCollectionEquality().equals(other.expenseByCategory, _this.expenseByCategory)&&const DeepCollectionEquality().equals(other.incomeByCategory, _this.incomeByCategory));
}


@override
int get hashCode {
  final _this = this as MonthlySummary;
  return Object.hash(runtimeType,_this.income,_this.expense,const DeepCollectionEquality().hash(_this.expenseByCategory),const DeepCollectionEquality().hash(_this.incomeByCategory));
}

@override
String toString() {
  final _this = this as MonthlySummary;
  return 'MonthlySummary(income: ${_this.income}, expense: ${_this.expense}, expenseByCategory: ${_this.expenseByCategory}, incomeByCategory: ${_this.incomeByCategory})';
}


}

/// @nodoc
abstract mixin class $MonthlySummaryCopyWith<$Res>  {
  factory $MonthlySummaryCopyWith(MonthlySummary value, $Res Function(MonthlySummary) _then) = _$MonthlySummaryCopyWithImpl;
@useResult
$Res call({
 int income, int expense, List<CategoryTotal> expenseByCategory, List<CategoryTotal> incomeByCategory
});




}
/// @nodoc
class _$MonthlySummaryCopyWithImpl<$Res>
    implements $MonthlySummaryCopyWith<$Res> {
  _$MonthlySummaryCopyWithImpl(this._self, this._then);

  final MonthlySummary _self;
  final $Res Function(MonthlySummary) _then;

/// Create a copy of MonthlySummary
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? income = null,Object? expense = null,Object? expenseByCategory = null,Object? incomeByCategory = null,}) {
  return _then(MonthlySummary(
income: null == income ? _self.income : income // ignore: cast_nullable_to_non_nullable
as int,expense: null == expense ? _self.expense : expense // ignore: cast_nullable_to_non_nullable
as int,expenseByCategory: null == expenseByCategory ? _self.expenseByCategory : expenseByCategory // ignore: cast_nullable_to_non_nullable
as List<CategoryTotal>,incomeByCategory: null == incomeByCategory ? _self.incomeByCategory : incomeByCategory // ignore: cast_nullable_to_non_nullable
as List<CategoryTotal>,
  ));
}

}


/// Adds pattern-matching-related methods to [MonthlySummary].
extension MonthlySummaryPatterns on MonthlySummary {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MonthlySummary value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MonthlySummary() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MonthlySummary value)  $default,){
final _that = this;
switch (_that) {
case _MonthlySummary():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MonthlySummary value)?  $default,){
final _that = this;
switch (_that) {
case _MonthlySummary() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int income,  int expense,  List<CategoryTotal> expenseByCategory,  List<CategoryTotal> incomeByCategory)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MonthlySummary() when $default != null:
return $default(_that.income,_that.expense,_that.expenseByCategory,_that.incomeByCategory);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int income,  int expense,  List<CategoryTotal> expenseByCategory,  List<CategoryTotal> incomeByCategory)  $default,) {final _that = this;
switch (_that) {
case _MonthlySummary():
return $default(_that.income,_that.expense,_that.expenseByCategory,_that.incomeByCategory);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int income,  int expense,  List<CategoryTotal> expenseByCategory,  List<CategoryTotal> incomeByCategory)?  $default,) {final _that = this;
switch (_that) {
case _MonthlySummary() when $default != null:
return $default(_that.income,_that.expense,_that.expenseByCategory,_that.incomeByCategory);case _:
  return null;

}
}

}

/// @nodoc


class _MonthlySummary extends MonthlySummary {
  const _MonthlySummary({this.income = 0, this.expense = 0,  List<CategoryTotal> expenseByCategory = const [],  List<CategoryTotal> incomeByCategory = const []}): _expenseByCategory = expenseByCategory,_incomeByCategory = incomeByCategory,super._();
  

@override@JsonKey() final  int income;
@override@JsonKey() final  int expense;
/// Urut dari nominal terbesar.
 final  List<CategoryTotal> _expenseByCategory;
/// Urut dari nominal terbesar.
@override@JsonKey() List<CategoryTotal> get expenseByCategory {
  if (_expenseByCategory is EqualUnmodifiableListView) return _expenseByCategory;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_expenseByCategory);
}

/// Urut dari nominal terbesar.
 final  List<CategoryTotal> _incomeByCategory;
/// Urut dari nominal terbesar.
@override@JsonKey() List<CategoryTotal> get incomeByCategory {
  if (_incomeByCategory is EqualUnmodifiableListView) return _incomeByCategory;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_incomeByCategory);
}


/// Create a copy of MonthlySummary
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MonthlySummaryCopyWith<_MonthlySummary> get copyWith => __$MonthlySummaryCopyWithImpl<_MonthlySummary>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _MonthlySummary&&(identical(other.income, income) || other.income == income)&&(identical(other.expense, expense) || other.expense == expense)&&const DeepCollectionEquality().equals(other.expenseByCategory, _expenseByCategory)&&const DeepCollectionEquality().equals(other.incomeByCategory, _incomeByCategory));
}


@override
int get hashCode {
    return Object.hash(runtimeType,income,expense,const DeepCollectionEquality().hash(_expenseByCategory),const DeepCollectionEquality().hash(_incomeByCategory));
}

@override
String toString() {
    return 'MonthlySummary(income: $income, expense: $expense, expenseByCategory: $expenseByCategory, incomeByCategory: $incomeByCategory)';
}


}

/// @nodoc
abstract mixin class _$MonthlySummaryCopyWith<$Res> implements $MonthlySummaryCopyWith<$Res> {
  factory _$MonthlySummaryCopyWith(_MonthlySummary value, $Res Function(_MonthlySummary) _then) = __$MonthlySummaryCopyWithImpl;
@override @useResult
$Res call({
 int income, int expense, List<CategoryTotal> expenseByCategory, List<CategoryTotal> incomeByCategory
});




}
/// @nodoc
class __$MonthlySummaryCopyWithImpl<$Res>
    implements _$MonthlySummaryCopyWith<$Res> {
  __$MonthlySummaryCopyWithImpl(this._self, this._then);

  final _MonthlySummary _self;
  final $Res Function(_MonthlySummary) _then;

/// Create a copy of MonthlySummary
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? income = null,Object? expense = null,Object? expenseByCategory = null,Object? incomeByCategory = null,}) {
  return _then(_MonthlySummary(
income: null == income ? _self.income : income // ignore: cast_nullable_to_non_nullable
as int,expense: null == expense ? _self.expense : expense // ignore: cast_nullable_to_non_nullable
as int,expenseByCategory: null == expenseByCategory ? _self._expenseByCategory : expenseByCategory // ignore: cast_nullable_to_non_nullable
as List<CategoryTotal>,incomeByCategory: null == incomeByCategory ? _self._incomeByCategory : incomeByCategory // ignore: cast_nullable_to_non_nullable
as List<CategoryTotal>,
  ));
}


}

// dart format on
