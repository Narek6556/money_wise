// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'nav_event.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$NavEvent {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NavEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'NavEvent()';
}


}

/// @nodoc
class $NavEventCopyWith<$Res>  {
$NavEventCopyWith(NavEvent _, $Res Function(NavEvent) __);
}


/// Adds pattern-matching-related methods to [NavEvent].
extension NavEventPatterns on NavEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( NavPop value)?  pop,TResult Function( NavOpenExpenseDetail value)?  openExpenseDetail,TResult Function( NavOpenAddExpense value)?  openAddExpense,TResult Function( NavOpenMonthlyIncome value)?  openMonthlyIncome,TResult Function( NavOpenExpectedIncomeSheet value)?  openExpectedIncomeSheet,TResult Function( NavOpenAddIncomeEntrySheet value)?  openAddIncomeEntrySheet,TResult Function( NavOpenExpenseList value)?  openExpenseList,TResult Function( NavOpenSavingsGoalSheet value)?  openSavingsGoalSheet,required TResult orElse(),}){
final _that = this;
switch (_that) {
case NavPop() when pop != null:
return pop(_that);case NavOpenExpenseDetail() when openExpenseDetail != null:
return openExpenseDetail(_that);case NavOpenAddExpense() when openAddExpense != null:
return openAddExpense(_that);case NavOpenMonthlyIncome() when openMonthlyIncome != null:
return openMonthlyIncome(_that);case NavOpenExpectedIncomeSheet() when openExpectedIncomeSheet != null:
return openExpectedIncomeSheet(_that);case NavOpenAddIncomeEntrySheet() when openAddIncomeEntrySheet != null:
return openAddIncomeEntrySheet(_that);case NavOpenExpenseList() when openExpenseList != null:
return openExpenseList(_that);case NavOpenSavingsGoalSheet() when openSavingsGoalSheet != null:
return openSavingsGoalSheet(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( NavPop value)  pop,required TResult Function( NavOpenExpenseDetail value)  openExpenseDetail,required TResult Function( NavOpenAddExpense value)  openAddExpense,required TResult Function( NavOpenMonthlyIncome value)  openMonthlyIncome,required TResult Function( NavOpenExpectedIncomeSheet value)  openExpectedIncomeSheet,required TResult Function( NavOpenAddIncomeEntrySheet value)  openAddIncomeEntrySheet,required TResult Function( NavOpenExpenseList value)  openExpenseList,required TResult Function( NavOpenSavingsGoalSheet value)  openSavingsGoalSheet,}){
final _that = this;
switch (_that) {
case NavPop():
return pop(_that);case NavOpenExpenseDetail():
return openExpenseDetail(_that);case NavOpenAddExpense():
return openAddExpense(_that);case NavOpenMonthlyIncome():
return openMonthlyIncome(_that);case NavOpenExpectedIncomeSheet():
return openExpectedIncomeSheet(_that);case NavOpenAddIncomeEntrySheet():
return openAddIncomeEntrySheet(_that);case NavOpenExpenseList():
return openExpenseList(_that);case NavOpenSavingsGoalSheet():
return openSavingsGoalSheet(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( NavPop value)?  pop,TResult? Function( NavOpenExpenseDetail value)?  openExpenseDetail,TResult? Function( NavOpenAddExpense value)?  openAddExpense,TResult? Function( NavOpenMonthlyIncome value)?  openMonthlyIncome,TResult? Function( NavOpenExpectedIncomeSheet value)?  openExpectedIncomeSheet,TResult? Function( NavOpenAddIncomeEntrySheet value)?  openAddIncomeEntrySheet,TResult? Function( NavOpenExpenseList value)?  openExpenseList,TResult? Function( NavOpenSavingsGoalSheet value)?  openSavingsGoalSheet,}){
final _that = this;
switch (_that) {
case NavPop() when pop != null:
return pop(_that);case NavOpenExpenseDetail() when openExpenseDetail != null:
return openExpenseDetail(_that);case NavOpenAddExpense() when openAddExpense != null:
return openAddExpense(_that);case NavOpenMonthlyIncome() when openMonthlyIncome != null:
return openMonthlyIncome(_that);case NavOpenExpectedIncomeSheet() when openExpectedIncomeSheet != null:
return openExpectedIncomeSheet(_that);case NavOpenAddIncomeEntrySheet() when openAddIncomeEntrySheet != null:
return openAddIncomeEntrySheet(_that);case NavOpenExpenseList() when openExpenseList != null:
return openExpenseList(_that);case NavOpenSavingsGoalSheet() when openSavingsGoalSheet != null:
return openSavingsGoalSheet(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  pop,TResult Function( int id)?  openExpenseDetail,TResult Function()?  openAddExpense,TResult Function( int year,  int month)?  openMonthlyIncome,TResult Function()?  openExpectedIncomeSheet,TResult Function()?  openAddIncomeEntrySheet,TResult Function()?  openExpenseList,TResult Function()?  openSavingsGoalSheet,required TResult orElse(),}) {final _that = this;
switch (_that) {
case NavPop() when pop != null:
return pop();case NavOpenExpenseDetail() when openExpenseDetail != null:
return openExpenseDetail(_that.id);case NavOpenAddExpense() when openAddExpense != null:
return openAddExpense();case NavOpenMonthlyIncome() when openMonthlyIncome != null:
return openMonthlyIncome(_that.year,_that.month);case NavOpenExpectedIncomeSheet() when openExpectedIncomeSheet != null:
return openExpectedIncomeSheet();case NavOpenAddIncomeEntrySheet() when openAddIncomeEntrySheet != null:
return openAddIncomeEntrySheet();case NavOpenExpenseList() when openExpenseList != null:
return openExpenseList();case NavOpenSavingsGoalSheet() when openSavingsGoalSheet != null:
return openSavingsGoalSheet();case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  pop,required TResult Function( int id)  openExpenseDetail,required TResult Function()  openAddExpense,required TResult Function( int year,  int month)  openMonthlyIncome,required TResult Function()  openExpectedIncomeSheet,required TResult Function()  openAddIncomeEntrySheet,required TResult Function()  openExpenseList,required TResult Function()  openSavingsGoalSheet,}) {final _that = this;
switch (_that) {
case NavPop():
return pop();case NavOpenExpenseDetail():
return openExpenseDetail(_that.id);case NavOpenAddExpense():
return openAddExpense();case NavOpenMonthlyIncome():
return openMonthlyIncome(_that.year,_that.month);case NavOpenExpectedIncomeSheet():
return openExpectedIncomeSheet();case NavOpenAddIncomeEntrySheet():
return openAddIncomeEntrySheet();case NavOpenExpenseList():
return openExpenseList();case NavOpenSavingsGoalSheet():
return openSavingsGoalSheet();}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  pop,TResult? Function( int id)?  openExpenseDetail,TResult? Function()?  openAddExpense,TResult? Function( int year,  int month)?  openMonthlyIncome,TResult? Function()?  openExpectedIncomeSheet,TResult? Function()?  openAddIncomeEntrySheet,TResult? Function()?  openExpenseList,TResult? Function()?  openSavingsGoalSheet,}) {final _that = this;
switch (_that) {
case NavPop() when pop != null:
return pop();case NavOpenExpenseDetail() when openExpenseDetail != null:
return openExpenseDetail(_that.id);case NavOpenAddExpense() when openAddExpense != null:
return openAddExpense();case NavOpenMonthlyIncome() when openMonthlyIncome != null:
return openMonthlyIncome(_that.year,_that.month);case NavOpenExpectedIncomeSheet() when openExpectedIncomeSheet != null:
return openExpectedIncomeSheet();case NavOpenAddIncomeEntrySheet() when openAddIncomeEntrySheet != null:
return openAddIncomeEntrySheet();case NavOpenExpenseList() when openExpenseList != null:
return openExpenseList();case NavOpenSavingsGoalSheet() when openSavingsGoalSheet != null:
return openSavingsGoalSheet();case _:
  return null;

}
}

}

/// @nodoc


class NavPop implements NavEvent {
  const NavPop();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NavPop);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'NavEvent.pop()';
}


}




/// @nodoc


class NavOpenExpenseDetail implements NavEvent {
  const NavOpenExpenseDetail(this.id);
  

 final  int id;

/// Create a copy of NavEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NavOpenExpenseDetailCopyWith<NavOpenExpenseDetail> get copyWith => _$NavOpenExpenseDetailCopyWithImpl<NavOpenExpenseDetail>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NavOpenExpenseDetail&&(identical(other.id, id) || other.id == id));
}


@override
int get hashCode => Object.hash(runtimeType,id);

@override
String toString() {
  return 'NavEvent.openExpenseDetail(id: $id)';
}


}

/// @nodoc
abstract mixin class $NavOpenExpenseDetailCopyWith<$Res> implements $NavEventCopyWith<$Res> {
  factory $NavOpenExpenseDetailCopyWith(NavOpenExpenseDetail value, $Res Function(NavOpenExpenseDetail) _then) = _$NavOpenExpenseDetailCopyWithImpl;
@useResult
$Res call({
 int id
});




}
/// @nodoc
class _$NavOpenExpenseDetailCopyWithImpl<$Res>
    implements $NavOpenExpenseDetailCopyWith<$Res> {
  _$NavOpenExpenseDetailCopyWithImpl(this._self, this._then);

  final NavOpenExpenseDetail _self;
  final $Res Function(NavOpenExpenseDetail) _then;

/// Create a copy of NavEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? id = null,}) {
  return _then(NavOpenExpenseDetail(
null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc


class NavOpenAddExpense implements NavEvent {
  const NavOpenAddExpense();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NavOpenAddExpense);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'NavEvent.openAddExpense()';
}


}




/// @nodoc


class NavOpenMonthlyIncome implements NavEvent {
  const NavOpenMonthlyIncome(this.year, this.month);
  

 final  int year;
 final  int month;

/// Create a copy of NavEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NavOpenMonthlyIncomeCopyWith<NavOpenMonthlyIncome> get copyWith => _$NavOpenMonthlyIncomeCopyWithImpl<NavOpenMonthlyIncome>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NavOpenMonthlyIncome&&(identical(other.year, year) || other.year == year)&&(identical(other.month, month) || other.month == month));
}


@override
int get hashCode => Object.hash(runtimeType,year,month);

@override
String toString() {
  return 'NavEvent.openMonthlyIncome(year: $year, month: $month)';
}


}

/// @nodoc
abstract mixin class $NavOpenMonthlyIncomeCopyWith<$Res> implements $NavEventCopyWith<$Res> {
  factory $NavOpenMonthlyIncomeCopyWith(NavOpenMonthlyIncome value, $Res Function(NavOpenMonthlyIncome) _then) = _$NavOpenMonthlyIncomeCopyWithImpl;
@useResult
$Res call({
 int year, int month
});




}
/// @nodoc
class _$NavOpenMonthlyIncomeCopyWithImpl<$Res>
    implements $NavOpenMonthlyIncomeCopyWith<$Res> {
  _$NavOpenMonthlyIncomeCopyWithImpl(this._self, this._then);

  final NavOpenMonthlyIncome _self;
  final $Res Function(NavOpenMonthlyIncome) _then;

/// Create a copy of NavEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? year = null,Object? month = null,}) {
  return _then(NavOpenMonthlyIncome(
null == year ? _self.year : year // ignore: cast_nullable_to_non_nullable
as int,null == month ? _self.month : month // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc


class NavOpenExpectedIncomeSheet implements NavEvent {
  const NavOpenExpectedIncomeSheet();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NavOpenExpectedIncomeSheet);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'NavEvent.openExpectedIncomeSheet()';
}


}




/// @nodoc


class NavOpenAddIncomeEntrySheet implements NavEvent {
  const NavOpenAddIncomeEntrySheet();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NavOpenAddIncomeEntrySheet);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'NavEvent.openAddIncomeEntrySheet()';
}


}




/// @nodoc


class NavOpenExpenseList implements NavEvent {
  const NavOpenExpenseList();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NavOpenExpenseList);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'NavEvent.openExpenseList()';
}


}




/// @nodoc


class NavOpenSavingsGoalSheet implements NavEvent {
  const NavOpenSavingsGoalSheet();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NavOpenSavingsGoalSheet);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'NavEvent.openSavingsGoalSheet()';
}


}




// dart format on
