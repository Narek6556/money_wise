// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'monthly_income.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$MonthlyIncome {

 int get id; int get year; int get month; int get expectedIncome; int? get savingsGoal; DateTime get createdAt; DateTime get updatedAt;
/// Create a copy of MonthlyIncome
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MonthlyIncomeCopyWith<MonthlyIncome> get copyWith => _$MonthlyIncomeCopyWithImpl<MonthlyIncome>(this as MonthlyIncome, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MonthlyIncome&&(identical(other.id, id) || other.id == id)&&(identical(other.year, year) || other.year == year)&&(identical(other.month, month) || other.month == month)&&(identical(other.expectedIncome, expectedIncome) || other.expectedIncome == expectedIncome)&&(identical(other.savingsGoal, savingsGoal) || other.savingsGoal == savingsGoal)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
}


@override
int get hashCode => Object.hash(runtimeType,id,year,month,expectedIncome,savingsGoal,createdAt,updatedAt);

@override
String toString() {
  return 'MonthlyIncome(id: $id, year: $year, month: $month, expectedIncome: $expectedIncome, savingsGoal: $savingsGoal, createdAt: $createdAt, updatedAt: $updatedAt)';
}


}

/// @nodoc
abstract mixin class $MonthlyIncomeCopyWith<$Res>  {
  factory $MonthlyIncomeCopyWith(MonthlyIncome value, $Res Function(MonthlyIncome) _then) = _$MonthlyIncomeCopyWithImpl;
@useResult
$Res call({
 int id, int year, int month, int expectedIncome, int? savingsGoal, DateTime createdAt, DateTime updatedAt
});




}
/// @nodoc
class _$MonthlyIncomeCopyWithImpl<$Res>
    implements $MonthlyIncomeCopyWith<$Res> {
  _$MonthlyIncomeCopyWithImpl(this._self, this._then);

  final MonthlyIncome _self;
  final $Res Function(MonthlyIncome) _then;

/// Create a copy of MonthlyIncome
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? year = null,Object? month = null,Object? expectedIncome = null,Object? savingsGoal = freezed,Object? createdAt = null,Object? updatedAt = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,year: null == year ? _self.year : year // ignore: cast_nullable_to_non_nullable
as int,month: null == month ? _self.month : month // ignore: cast_nullable_to_non_nullable
as int,expectedIncome: null == expectedIncome ? _self.expectedIncome : expectedIncome // ignore: cast_nullable_to_non_nullable
as int,savingsGoal: freezed == savingsGoal ? _self.savingsGoal : savingsGoal // ignore: cast_nullable_to_non_nullable
as int?,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

}


/// Adds pattern-matching-related methods to [MonthlyIncome].
extension MonthlyIncomePatterns on MonthlyIncome {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MonthlyIncome value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MonthlyIncome() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MonthlyIncome value)  $default,){
final _that = this;
switch (_that) {
case _MonthlyIncome():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MonthlyIncome value)?  $default,){
final _that = this;
switch (_that) {
case _MonthlyIncome() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  int year,  int month,  int expectedIncome,  int? savingsGoal,  DateTime createdAt,  DateTime updatedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MonthlyIncome() when $default != null:
return $default(_that.id,_that.year,_that.month,_that.expectedIncome,_that.savingsGoal,_that.createdAt,_that.updatedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  int year,  int month,  int expectedIncome,  int? savingsGoal,  DateTime createdAt,  DateTime updatedAt)  $default,) {final _that = this;
switch (_that) {
case _MonthlyIncome():
return $default(_that.id,_that.year,_that.month,_that.expectedIncome,_that.savingsGoal,_that.createdAt,_that.updatedAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  int year,  int month,  int expectedIncome,  int? savingsGoal,  DateTime createdAt,  DateTime updatedAt)?  $default,) {final _that = this;
switch (_that) {
case _MonthlyIncome() when $default != null:
return $default(_that.id,_that.year,_that.month,_that.expectedIncome,_that.savingsGoal,_that.createdAt,_that.updatedAt);case _:
  return null;

}
}

}

/// @nodoc


class _MonthlyIncome implements MonthlyIncome {
  const _MonthlyIncome({required this.id, required this.year, required this.month, required this.expectedIncome, this.savingsGoal, required this.createdAt, required this.updatedAt});
  

@override final  int id;
@override final  int year;
@override final  int month;
@override final  int expectedIncome;
@override final  int? savingsGoal;
@override final  DateTime createdAt;
@override final  DateTime updatedAt;

/// Create a copy of MonthlyIncome
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MonthlyIncomeCopyWith<_MonthlyIncome> get copyWith => __$MonthlyIncomeCopyWithImpl<_MonthlyIncome>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _MonthlyIncome&&(identical(other.id, id) || other.id == id)&&(identical(other.year, year) || other.year == year)&&(identical(other.month, month) || other.month == month)&&(identical(other.expectedIncome, expectedIncome) || other.expectedIncome == expectedIncome)&&(identical(other.savingsGoal, savingsGoal) || other.savingsGoal == savingsGoal)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
}


@override
int get hashCode => Object.hash(runtimeType,id,year,month,expectedIncome,savingsGoal,createdAt,updatedAt);

@override
String toString() {
  return 'MonthlyIncome(id: $id, year: $year, month: $month, expectedIncome: $expectedIncome, savingsGoal: $savingsGoal, createdAt: $createdAt, updatedAt: $updatedAt)';
}


}

/// @nodoc
abstract mixin class _$MonthlyIncomeCopyWith<$Res> implements $MonthlyIncomeCopyWith<$Res> {
  factory _$MonthlyIncomeCopyWith(_MonthlyIncome value, $Res Function(_MonthlyIncome) _then) = __$MonthlyIncomeCopyWithImpl;
@override @useResult
$Res call({
 int id, int year, int month, int expectedIncome, int? savingsGoal, DateTime createdAt, DateTime updatedAt
});




}
/// @nodoc
class __$MonthlyIncomeCopyWithImpl<$Res>
    implements _$MonthlyIncomeCopyWith<$Res> {
  __$MonthlyIncomeCopyWithImpl(this._self, this._then);

  final _MonthlyIncome _self;
  final $Res Function(_MonthlyIncome) _then;

/// Create a copy of MonthlyIncome
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? year = null,Object? month = null,Object? expectedIncome = null,Object? savingsGoal = freezed,Object? createdAt = null,Object? updatedAt = null,}) {
  return _then(_MonthlyIncome(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,year: null == year ? _self.year : year // ignore: cast_nullable_to_non_nullable
as int,month: null == month ? _self.month : month // ignore: cast_nullable_to_non_nullable
as int,expectedIncome: null == expectedIncome ? _self.expectedIncome : expectedIncome // ignore: cast_nullable_to_non_nullable
as int,savingsGoal: freezed == savingsGoal ? _self.savingsGoal : savingsGoal // ignore: cast_nullable_to_non_nullable
as int?,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}

// dart format on
