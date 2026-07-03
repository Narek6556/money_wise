// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'label_row.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$LabelRow {

 int get id; String get name; String get color; String? get icon; DateTime get createdAt;
/// Create a copy of LabelRow
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LabelRowCopyWith<LabelRow> get copyWith => _$LabelRowCopyWithImpl<LabelRow>(this as LabelRow, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LabelRow&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.color, color) || other.color == color)&&(identical(other.icon, icon) || other.icon == icon)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}


@override
int get hashCode => Object.hash(runtimeType,id,name,color,icon,createdAt);

@override
String toString() {
  return 'LabelRow(id: $id, name: $name, color: $color, icon: $icon, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class $LabelRowCopyWith<$Res>  {
  factory $LabelRowCopyWith(LabelRow value, $Res Function(LabelRow) _then) = _$LabelRowCopyWithImpl;
@useResult
$Res call({
 int id, String name, String color, String? icon, DateTime createdAt
});




}
/// @nodoc
class _$LabelRowCopyWithImpl<$Res>
    implements $LabelRowCopyWith<$Res> {
  _$LabelRowCopyWithImpl(this._self, this._then);

  final LabelRow _self;
  final $Res Function(LabelRow) _then;

/// Create a copy of LabelRow
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? color = null,Object? icon = freezed,Object? createdAt = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,color: null == color ? _self.color : color // ignore: cast_nullable_to_non_nullable
as String,icon: freezed == icon ? _self.icon : icon // ignore: cast_nullable_to_non_nullable
as String?,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

}


/// Adds pattern-matching-related methods to [LabelRow].
extension LabelRowPatterns on LabelRow {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LabelRow value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LabelRow() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LabelRow value)  $default,){
final _that = this;
switch (_that) {
case _LabelRow():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LabelRow value)?  $default,){
final _that = this;
switch (_that) {
case _LabelRow() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String name,  String color,  String? icon,  DateTime createdAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LabelRow() when $default != null:
return $default(_that.id,_that.name,_that.color,_that.icon,_that.createdAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String name,  String color,  String? icon,  DateTime createdAt)  $default,) {final _that = this;
switch (_that) {
case _LabelRow():
return $default(_that.id,_that.name,_that.color,_that.icon,_that.createdAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String name,  String color,  String? icon,  DateTime createdAt)?  $default,) {final _that = this;
switch (_that) {
case _LabelRow() when $default != null:
return $default(_that.id,_that.name,_that.color,_that.icon,_that.createdAt);case _:
  return null;

}
}

}

/// @nodoc


class _LabelRow implements LabelRow {
  const _LabelRow({required this.id, required this.name, required this.color, this.icon, required this.createdAt});
  

@override final  int id;
@override final  String name;
@override final  String color;
@override final  String? icon;
@override final  DateTime createdAt;

/// Create a copy of LabelRow
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LabelRowCopyWith<_LabelRow> get copyWith => __$LabelRowCopyWithImpl<_LabelRow>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _LabelRow&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.color, color) || other.color == color)&&(identical(other.icon, icon) || other.icon == icon)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}


@override
int get hashCode => Object.hash(runtimeType,id,name,color,icon,createdAt);

@override
String toString() {
  return 'LabelRow(id: $id, name: $name, color: $color, icon: $icon, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class _$LabelRowCopyWith<$Res> implements $LabelRowCopyWith<$Res> {
  factory _$LabelRowCopyWith(_LabelRow value, $Res Function(_LabelRow) _then) = __$LabelRowCopyWithImpl;
@override @useResult
$Res call({
 int id, String name, String color, String? icon, DateTime createdAt
});




}
/// @nodoc
class __$LabelRowCopyWithImpl<$Res>
    implements _$LabelRowCopyWith<$Res> {
  __$LabelRowCopyWithImpl(this._self, this._then);

  final _LabelRow _self;
  final $Res Function(_LabelRow) _then;

/// Create a copy of LabelRow
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? color = null,Object? icon = freezed,Object? createdAt = null,}) {
  return _then(_LabelRow(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,color: null == color ? _self.color : color // ignore: cast_nullable_to_non_nullable
as String,icon: freezed == icon ? _self.icon : icon // ignore: cast_nullable_to_non_nullable
as String?,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}

// dart format on
