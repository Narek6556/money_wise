// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'event_bus.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$AppEvent {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AppEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'AppEvent()';
}


}

/// @nodoc
class $AppEventCopyWith<$Res>  {
$AppEventCopyWith(AppEvent _, $Res Function(AppEvent) __);
}


/// Adds pattern-matching-related methods to [AppEvent].
extension AppEventPatterns on AppEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( ExpenseAdded value)?  expenseAdded,TResult Function( ExpenseUpdated value)?  expenseUpdated,TResult Function( ExpenseDeleted value)?  expenseDeleted,TResult Function( LabelDeleted value)?  labelDeleted,required TResult orElse(),}){
final _that = this;
switch (_that) {
case ExpenseAdded() when expenseAdded != null:
return expenseAdded(_that);case ExpenseUpdated() when expenseUpdated != null:
return expenseUpdated(_that);case ExpenseDeleted() when expenseDeleted != null:
return expenseDeleted(_that);case LabelDeleted() when labelDeleted != null:
return labelDeleted(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( ExpenseAdded value)  expenseAdded,required TResult Function( ExpenseUpdated value)  expenseUpdated,required TResult Function( ExpenseDeleted value)  expenseDeleted,required TResult Function( LabelDeleted value)  labelDeleted,}){
final _that = this;
switch (_that) {
case ExpenseAdded():
return expenseAdded(_that);case ExpenseUpdated():
return expenseUpdated(_that);case ExpenseDeleted():
return expenseDeleted(_that);case LabelDeleted():
return labelDeleted(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( ExpenseAdded value)?  expenseAdded,TResult? Function( ExpenseUpdated value)?  expenseUpdated,TResult? Function( ExpenseDeleted value)?  expenseDeleted,TResult? Function( LabelDeleted value)?  labelDeleted,}){
final _that = this;
switch (_that) {
case ExpenseAdded() when expenseAdded != null:
return expenseAdded(_that);case ExpenseUpdated() when expenseUpdated != null:
return expenseUpdated(_that);case ExpenseDeleted() when expenseDeleted != null:
return expenseDeleted(_that);case LabelDeleted() when labelDeleted != null:
return labelDeleted(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( Expense expense)?  expenseAdded,TResult Function( Expense expense)?  expenseUpdated,TResult Function( int id)?  expenseDeleted,TResult Function( int id)?  labelDeleted,required TResult orElse(),}) {final _that = this;
switch (_that) {
case ExpenseAdded() when expenseAdded != null:
return expenseAdded(_that.expense);case ExpenseUpdated() when expenseUpdated != null:
return expenseUpdated(_that.expense);case ExpenseDeleted() when expenseDeleted != null:
return expenseDeleted(_that.id);case LabelDeleted() when labelDeleted != null:
return labelDeleted(_that.id);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( Expense expense)  expenseAdded,required TResult Function( Expense expense)  expenseUpdated,required TResult Function( int id)  expenseDeleted,required TResult Function( int id)  labelDeleted,}) {final _that = this;
switch (_that) {
case ExpenseAdded():
return expenseAdded(_that.expense);case ExpenseUpdated():
return expenseUpdated(_that.expense);case ExpenseDeleted():
return expenseDeleted(_that.id);case LabelDeleted():
return labelDeleted(_that.id);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( Expense expense)?  expenseAdded,TResult? Function( Expense expense)?  expenseUpdated,TResult? Function( int id)?  expenseDeleted,TResult? Function( int id)?  labelDeleted,}) {final _that = this;
switch (_that) {
case ExpenseAdded() when expenseAdded != null:
return expenseAdded(_that.expense);case ExpenseUpdated() when expenseUpdated != null:
return expenseUpdated(_that.expense);case ExpenseDeleted() when expenseDeleted != null:
return expenseDeleted(_that.id);case LabelDeleted() when labelDeleted != null:
return labelDeleted(_that.id);case _:
  return null;

}
}

}

/// @nodoc


class ExpenseAdded implements AppEvent {
  const ExpenseAdded(this.expense);
  

 final  Expense expense;

/// Create a copy of AppEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ExpenseAddedCopyWith<ExpenseAdded> get copyWith => _$ExpenseAddedCopyWithImpl<ExpenseAdded>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ExpenseAdded&&(identical(other.expense, expense) || other.expense == expense));
}


@override
int get hashCode => Object.hash(runtimeType,expense);

@override
String toString() {
  return 'AppEvent.expenseAdded(expense: $expense)';
}


}

/// @nodoc
abstract mixin class $ExpenseAddedCopyWith<$Res> implements $AppEventCopyWith<$Res> {
  factory $ExpenseAddedCopyWith(ExpenseAdded value, $Res Function(ExpenseAdded) _then) = _$ExpenseAddedCopyWithImpl;
@useResult
$Res call({
 Expense expense
});


$ExpenseCopyWith<$Res> get expense;

}
/// @nodoc
class _$ExpenseAddedCopyWithImpl<$Res>
    implements $ExpenseAddedCopyWith<$Res> {
  _$ExpenseAddedCopyWithImpl(this._self, this._then);

  final ExpenseAdded _self;
  final $Res Function(ExpenseAdded) _then;

/// Create a copy of AppEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? expense = null,}) {
  return _then(ExpenseAdded(
null == expense ? _self.expense : expense // ignore: cast_nullable_to_non_nullable
as Expense,
  ));
}

/// Create a copy of AppEvent
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ExpenseCopyWith<$Res> get expense {
  
  return $ExpenseCopyWith<$Res>(_self.expense, (value) {
    return _then(_self.copyWith(expense: value));
  });
}
}

/// @nodoc


class ExpenseUpdated implements AppEvent {
  const ExpenseUpdated(this.expense);
  

 final  Expense expense;

/// Create a copy of AppEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ExpenseUpdatedCopyWith<ExpenseUpdated> get copyWith => _$ExpenseUpdatedCopyWithImpl<ExpenseUpdated>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ExpenseUpdated&&(identical(other.expense, expense) || other.expense == expense));
}


@override
int get hashCode => Object.hash(runtimeType,expense);

@override
String toString() {
  return 'AppEvent.expenseUpdated(expense: $expense)';
}


}

/// @nodoc
abstract mixin class $ExpenseUpdatedCopyWith<$Res> implements $AppEventCopyWith<$Res> {
  factory $ExpenseUpdatedCopyWith(ExpenseUpdated value, $Res Function(ExpenseUpdated) _then) = _$ExpenseUpdatedCopyWithImpl;
@useResult
$Res call({
 Expense expense
});


$ExpenseCopyWith<$Res> get expense;

}
/// @nodoc
class _$ExpenseUpdatedCopyWithImpl<$Res>
    implements $ExpenseUpdatedCopyWith<$Res> {
  _$ExpenseUpdatedCopyWithImpl(this._self, this._then);

  final ExpenseUpdated _self;
  final $Res Function(ExpenseUpdated) _then;

/// Create a copy of AppEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? expense = null,}) {
  return _then(ExpenseUpdated(
null == expense ? _self.expense : expense // ignore: cast_nullable_to_non_nullable
as Expense,
  ));
}

/// Create a copy of AppEvent
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ExpenseCopyWith<$Res> get expense {
  
  return $ExpenseCopyWith<$Res>(_self.expense, (value) {
    return _then(_self.copyWith(expense: value));
  });
}
}

/// @nodoc


class ExpenseDeleted implements AppEvent {
  const ExpenseDeleted(this.id);
  

 final  int id;

/// Create a copy of AppEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ExpenseDeletedCopyWith<ExpenseDeleted> get copyWith => _$ExpenseDeletedCopyWithImpl<ExpenseDeleted>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ExpenseDeleted&&(identical(other.id, id) || other.id == id));
}


@override
int get hashCode => Object.hash(runtimeType,id);

@override
String toString() {
  return 'AppEvent.expenseDeleted(id: $id)';
}


}

/// @nodoc
abstract mixin class $ExpenseDeletedCopyWith<$Res> implements $AppEventCopyWith<$Res> {
  factory $ExpenseDeletedCopyWith(ExpenseDeleted value, $Res Function(ExpenseDeleted) _then) = _$ExpenseDeletedCopyWithImpl;
@useResult
$Res call({
 int id
});




}
/// @nodoc
class _$ExpenseDeletedCopyWithImpl<$Res>
    implements $ExpenseDeletedCopyWith<$Res> {
  _$ExpenseDeletedCopyWithImpl(this._self, this._then);

  final ExpenseDeleted _self;
  final $Res Function(ExpenseDeleted) _then;

/// Create a copy of AppEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? id = null,}) {
  return _then(ExpenseDeleted(
null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc


class LabelDeleted implements AppEvent {
  const LabelDeleted(this.id);
  

 final  int id;

/// Create a copy of AppEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LabelDeletedCopyWith<LabelDeleted> get copyWith => _$LabelDeletedCopyWithImpl<LabelDeleted>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LabelDeleted&&(identical(other.id, id) || other.id == id));
}


@override
int get hashCode => Object.hash(runtimeType,id);

@override
String toString() {
  return 'AppEvent.labelDeleted(id: $id)';
}


}

/// @nodoc
abstract mixin class $LabelDeletedCopyWith<$Res> implements $AppEventCopyWith<$Res> {
  factory $LabelDeletedCopyWith(LabelDeleted value, $Res Function(LabelDeleted) _then) = _$LabelDeletedCopyWithImpl;
@useResult
$Res call({
 int id
});




}
/// @nodoc
class _$LabelDeletedCopyWithImpl<$Res>
    implements $LabelDeletedCopyWith<$Res> {
  _$LabelDeletedCopyWithImpl(this._self, this._then);

  final LabelDeleted _self;
  final $Res Function(LabelDeleted) _then;

/// Create a copy of AppEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? id = null,}) {
  return _then(LabelDeleted(
null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
