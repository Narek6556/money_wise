// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'income_entry_row.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$IncomeEntryRow {

 int get id; int get monthlyIncomeId; int get amount; String? get source; DateTime get date; DateTime get createdAt;
/// Create a copy of IncomeEntryRow
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$IncomeEntryRowCopyWith<IncomeEntryRow> get copyWith => _$IncomeEntryRowCopyWithImpl<IncomeEntryRow>(this as IncomeEntryRow, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is IncomeEntryRow&&(identical(other.id, id) || other.id == id)&&(identical(other.monthlyIncomeId, monthlyIncomeId) || other.monthlyIncomeId == monthlyIncomeId)&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.source, source) || other.source == source)&&(identical(other.date, date) || other.date == date)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}


@override
int get hashCode => Object.hash(runtimeType,id,monthlyIncomeId,amount,source,date,createdAt);

@override
String toString() {
  return 'IncomeEntryRow(id: $id, monthlyIncomeId: $monthlyIncomeId, amount: $amount, source: $source, date: $date, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class $IncomeEntryRowCopyWith<$Res>  {
  factory $IncomeEntryRowCopyWith(IncomeEntryRow value, $Res Function(IncomeEntryRow) _then) = _$IncomeEntryRowCopyWithImpl;
@useResult
$Res call({
 int id, int monthlyIncomeId, int amount, String? source, DateTime date, DateTime createdAt
});




}
/// @nodoc
class _$IncomeEntryRowCopyWithImpl<$Res>
    implements $IncomeEntryRowCopyWith<$Res> {
  _$IncomeEntryRowCopyWithImpl(this._self, this._then);

  final IncomeEntryRow _self;
  final $Res Function(IncomeEntryRow) _then;

/// Create a copy of IncomeEntryRow
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? monthlyIncomeId = null,Object? amount = null,Object? source = freezed,Object? date = null,Object? createdAt = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,monthlyIncomeId: null == monthlyIncomeId ? _self.monthlyIncomeId : monthlyIncomeId // ignore: cast_nullable_to_non_nullable
as int,amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as int,source: freezed == source ? _self.source : source // ignore: cast_nullable_to_non_nullable
as String?,date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as DateTime,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

}


/// Adds pattern-matching-related methods to [IncomeEntryRow].
extension IncomeEntryRowPatterns on IncomeEntryRow {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _IncomeEntryRow value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _IncomeEntryRow() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _IncomeEntryRow value)  $default,){
final _that = this;
switch (_that) {
case _IncomeEntryRow():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _IncomeEntryRow value)?  $default,){
final _that = this;
switch (_that) {
case _IncomeEntryRow() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  int monthlyIncomeId,  int amount,  String? source,  DateTime date,  DateTime createdAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _IncomeEntryRow() when $default != null:
return $default(_that.id,_that.monthlyIncomeId,_that.amount,_that.source,_that.date,_that.createdAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  int monthlyIncomeId,  int amount,  String? source,  DateTime date,  DateTime createdAt)  $default,) {final _that = this;
switch (_that) {
case _IncomeEntryRow():
return $default(_that.id,_that.monthlyIncomeId,_that.amount,_that.source,_that.date,_that.createdAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  int monthlyIncomeId,  int amount,  String? source,  DateTime date,  DateTime createdAt)?  $default,) {final _that = this;
switch (_that) {
case _IncomeEntryRow() when $default != null:
return $default(_that.id,_that.monthlyIncomeId,_that.amount,_that.source,_that.date,_that.createdAt);case _:
  return null;

}
}

}

/// @nodoc


class _IncomeEntryRow implements IncomeEntryRow {
  const _IncomeEntryRow({required this.id, required this.monthlyIncomeId, required this.amount, this.source, required this.date, required this.createdAt});
  

@override final  int id;
@override final  int monthlyIncomeId;
@override final  int amount;
@override final  String? source;
@override final  DateTime date;
@override final  DateTime createdAt;

/// Create a copy of IncomeEntryRow
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$IncomeEntryRowCopyWith<_IncomeEntryRow> get copyWith => __$IncomeEntryRowCopyWithImpl<_IncomeEntryRow>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _IncomeEntryRow&&(identical(other.id, id) || other.id == id)&&(identical(other.monthlyIncomeId, monthlyIncomeId) || other.monthlyIncomeId == monthlyIncomeId)&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.source, source) || other.source == source)&&(identical(other.date, date) || other.date == date)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}


@override
int get hashCode => Object.hash(runtimeType,id,monthlyIncomeId,amount,source,date,createdAt);

@override
String toString() {
  return 'IncomeEntryRow(id: $id, monthlyIncomeId: $monthlyIncomeId, amount: $amount, source: $source, date: $date, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class _$IncomeEntryRowCopyWith<$Res> implements $IncomeEntryRowCopyWith<$Res> {
  factory _$IncomeEntryRowCopyWith(_IncomeEntryRow value, $Res Function(_IncomeEntryRow) _then) = __$IncomeEntryRowCopyWithImpl;
@override @useResult
$Res call({
 int id, int monthlyIncomeId, int amount, String? source, DateTime date, DateTime createdAt
});




}
/// @nodoc
class __$IncomeEntryRowCopyWithImpl<$Res>
    implements _$IncomeEntryRowCopyWith<$Res> {
  __$IncomeEntryRowCopyWithImpl(this._self, this._then);

  final _IncomeEntryRow _self;
  final $Res Function(_IncomeEntryRow) _then;

/// Create a copy of IncomeEntryRow
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? monthlyIncomeId = null,Object? amount = null,Object? source = freezed,Object? date = null,Object? createdAt = null,}) {
  return _then(_IncomeEntryRow(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,monthlyIncomeId: null == monthlyIncomeId ? _self.monthlyIncomeId : monthlyIncomeId // ignore: cast_nullable_to_non_nullable
as int,amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as int,source: freezed == source ? _self.source : source // ignore: cast_nullable_to_non_nullable
as String?,date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as DateTime,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}

// dart format on
