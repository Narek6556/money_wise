// dart format width=80
// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// AutoRouterGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:auto_route/auto_route.dart' as _i12;
import 'package:flutter/material.dart' as _i13;
import 'package:money_wise/features/analytics/presentation/pages/analytics_page.dart'
    as _i2;
import 'package:money_wise/features/dashboard/presentation/pages/dashboard_page.dart'
    as _i3;
import 'package:money_wise/features/expenses/presentation/pages/add_expense_page.dart'
    as _i1;
import 'package:money_wise/features/expenses/presentation/pages/expense_detail_page.dart'
    as _i4;
import 'package:money_wise/features/expenses/presentation/pages/expenses_list_page.dart'
    as _i5;
import 'package:money_wise/features/income/presentation/pages/monthly_income_page.dart'
    as _i8;
import 'package:money_wise/features/labels/presentation/pages/label_form_page.dart'
    as _i6;
import 'package:money_wise/features/labels/presentation/pages/labels_page.dart'
    as _i7;
import 'package:money_wise/features/onboarding/presentation/pages/onboarding_page.dart'
    as _i9;
import 'package:money_wise/features/settings/presentation/pages/settings_page.dart'
    as _i10;
import 'package:money_wise/features/shell/presentation/pages/shell_page.dart'
    as _i11;

/// generated route for
/// [_i1.AddExpensePage]
class AddExpenseRoute extends _i12.PageRouteInfo<AddExpenseRouteArgs> {
  AddExpenseRoute({
    _i13.Key? key,
    DateTime? initialDate,
    List<_i12.PageRouteInfo>? children,
  }) : super(
         AddExpenseRoute.name,
         args: AddExpenseRouteArgs(key: key, initialDate: initialDate),
         initialChildren: children,
       );

  static const String name = 'AddExpenseRoute';

  static _i12.PageInfo page = _i12.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<AddExpenseRouteArgs>(
        orElse: () => const AddExpenseRouteArgs(),
      );
      return _i1.AddExpensePage(key: args.key, initialDate: args.initialDate);
    },
  );
}

class AddExpenseRouteArgs {
  const AddExpenseRouteArgs({this.key, this.initialDate});

  final _i13.Key? key;

  final DateTime? initialDate;

  @override
  String toString() {
    return 'AddExpenseRouteArgs{key: $key, initialDate: $initialDate}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! AddExpenseRouteArgs) return false;
    return key == other.key && initialDate == other.initialDate;
  }

  @override
  int get hashCode => key.hashCode ^ initialDate.hashCode;
}

/// generated route for
/// [_i2.AnalyticsPage]
class AnalyticsRoute extends _i12.PageRouteInfo<void> {
  const AnalyticsRoute({List<_i12.PageRouteInfo>? children})
    : super(AnalyticsRoute.name, initialChildren: children);

  static const String name = 'AnalyticsRoute';

  static _i12.PageInfo page = _i12.PageInfo(
    name,
    builder: (data) {
      return const _i2.AnalyticsPage();
    },
  );
}

/// generated route for
/// [_i3.DashboardPage]
class DashboardRoute extends _i12.PageRouteInfo<void> {
  const DashboardRoute({List<_i12.PageRouteInfo>? children})
    : super(DashboardRoute.name, initialChildren: children);

  static const String name = 'DashboardRoute';

  static _i12.PageInfo page = _i12.PageInfo(
    name,
    builder: (data) {
      return const _i3.DashboardPage();
    },
  );
}

/// generated route for
/// [_i4.ExpenseDetailPage]
class ExpenseDetailRoute extends _i12.PageRouteInfo<ExpenseDetailRouteArgs> {
  ExpenseDetailRoute({
    _i13.Key? key,
    required int id,
    List<_i12.PageRouteInfo>? children,
  }) : super(
         ExpenseDetailRoute.name,
         args: ExpenseDetailRouteArgs(key: key, id: id),
         initialChildren: children,
       );

  static const String name = 'ExpenseDetailRoute';

  static _i12.PageInfo page = _i12.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<ExpenseDetailRouteArgs>();
      return _i4.ExpenseDetailPage(key: args.key, id: args.id);
    },
  );
}

class ExpenseDetailRouteArgs {
  const ExpenseDetailRouteArgs({this.key, required this.id});

  final _i13.Key? key;

  final int id;

  @override
  String toString() {
    return 'ExpenseDetailRouteArgs{key: $key, id: $id}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! ExpenseDetailRouteArgs) return false;
    return key == other.key && id == other.id;
  }

  @override
  int get hashCode => key.hashCode ^ id.hashCode;
}

/// generated route for
/// [_i5.ExpensesListPage]
class ExpensesListRoute extends _i12.PageRouteInfo<void> {
  const ExpensesListRoute({List<_i12.PageRouteInfo>? children})
    : super(ExpensesListRoute.name, initialChildren: children);

  static const String name = 'ExpensesListRoute';

  static _i12.PageInfo page = _i12.PageInfo(
    name,
    builder: (data) {
      return const _i5.ExpensesListPage();
    },
  );
}

/// generated route for
/// [_i6.LabelFormPage]
class LabelFormRoute extends _i12.PageRouteInfo<void> {
  const LabelFormRoute({List<_i12.PageRouteInfo>? children})
    : super(LabelFormRoute.name, initialChildren: children);

  static const String name = 'LabelFormRoute';

  static _i12.PageInfo page = _i12.PageInfo(
    name,
    builder: (data) {
      return const _i6.LabelFormPage();
    },
  );
}

/// generated route for
/// [_i7.LabelsPage]
class LabelsRoute extends _i12.PageRouteInfo<void> {
  const LabelsRoute({List<_i12.PageRouteInfo>? children})
    : super(LabelsRoute.name, initialChildren: children);

  static const String name = 'LabelsRoute';

  static _i12.PageInfo page = _i12.PageInfo(
    name,
    builder: (data) {
      return const _i7.LabelsPage();
    },
  );
}

/// generated route for
/// [_i8.MonthlyIncomePage]
class MonthlyIncomeRoute extends _i12.PageRouteInfo<void> {
  const MonthlyIncomeRoute({List<_i12.PageRouteInfo>? children})
    : super(MonthlyIncomeRoute.name, initialChildren: children);

  static const String name = 'MonthlyIncomeRoute';

  static _i12.PageInfo page = _i12.PageInfo(
    name,
    builder: (data) {
      return const _i8.MonthlyIncomePage();
    },
  );
}

/// generated route for
/// [_i9.OnboardingPage]
class OnboardingRoute extends _i12.PageRouteInfo<void> {
  const OnboardingRoute({List<_i12.PageRouteInfo>? children})
    : super(OnboardingRoute.name, initialChildren: children);

  static const String name = 'OnboardingRoute';

  static _i12.PageInfo page = _i12.PageInfo(
    name,
    builder: (data) {
      return const _i9.OnboardingPage();
    },
  );
}

/// generated route for
/// [_i10.SettingsPage]
class SettingsRoute extends _i12.PageRouteInfo<void> {
  const SettingsRoute({List<_i12.PageRouteInfo>? children})
    : super(SettingsRoute.name, initialChildren: children);

  static const String name = 'SettingsRoute';

  static _i12.PageInfo page = _i12.PageInfo(
    name,
    builder: (data) {
      return const _i10.SettingsPage();
    },
  );
}

/// generated route for
/// [_i11.ShellPage]
class ShellRoute extends _i12.PageRouteInfo<void> {
  const ShellRoute({List<_i12.PageRouteInfo>? children})
    : super(ShellRoute.name, initialChildren: children);

  static const String name = 'ShellRoute';

  static _i12.PageInfo page = _i12.PageInfo(
    name,
    builder: (data) {
      return const _i11.ShellPage();
    },
  );
}
