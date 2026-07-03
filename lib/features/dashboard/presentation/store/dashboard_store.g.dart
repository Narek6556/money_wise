// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'dashboard_store.dart';

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic, no_leading_underscores_for_local_identifiers

mixin _$DashboardStore on _DashboardStore, Store {
  Computed<String>? _$monthLabelComputed;

  @override
  String get monthLabel => (_$monthLabelComputed ??= Computed<String>(
    () => super.monthLabel,
    name: '_DashboardStore.monthLabel',
  )).value;
  Computed<bool>? _$canGoNextComputed;

  @override
  bool get canGoNext => (_$canGoNextComputed ??= Computed<bool>(
    () => super.canGoNext,
    name: '_DashboardStore.canGoNext',
  )).value;

  late final _$_selectedMonthAtom = Atom(
    name: '_DashboardStore._selectedMonth',
    context: context,
  );

  DateTime get selectedMonth {
    _$_selectedMonthAtom.reportRead();
    return super._selectedMonth;
  }

  @override
  DateTime get _selectedMonth => selectedMonth;

  @override
  set _selectedMonth(DateTime value) {
    _$_selectedMonthAtom.reportWrite(value, super._selectedMonth, () {
      super._selectedMonth = value;
    });
  }

  late final _$_totalExpensesAtom = Atom(
    name: '_DashboardStore._totalExpenses',
    context: context,
  );

  int get totalExpenses {
    _$_totalExpensesAtom.reportRead();
    return super._totalExpenses;
  }

  @override
  int get _totalExpenses => totalExpenses;

  @override
  set _totalExpenses(int value) {
    _$_totalExpensesAtom.reportWrite(value, super._totalExpenses, () {
      super._totalExpenses = value;
    });
  }

  late final _$_expectedIncomeAtom = Atom(
    name: '_DashboardStore._expectedIncome',
    context: context,
  );

  int get expectedIncome {
    _$_expectedIncomeAtom.reportRead();
    return super._expectedIncome;
  }

  @override
  int get _expectedIncome => expectedIncome;

  @override
  set _expectedIncome(int value) {
    _$_expectedIncomeAtom.reportWrite(value, super._expectedIncome, () {
      super._expectedIncome = value;
    });
  }

  late final _$_DashboardStoreActionController = ActionController(
    name: '_DashboardStore',
    context: context,
  );

  @override
  void _selectMonth(DateTime month) {
    final _$actionInfo = _$_DashboardStoreActionController.startAction(
      name: '_DashboardStore._selectMonth',
    );
    try {
      return super._selectMonth(month);
    } finally {
      _$_DashboardStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void _onExpenses(List<Expense> list) {
    final _$actionInfo = _$_DashboardStoreActionController.startAction(
      name: '_DashboardStore._onExpenses',
    );
    try {
      return super._onExpenses(list);
    } finally {
      _$_DashboardStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void prevMonth() {
    final _$actionInfo = _$_DashboardStoreActionController.startAction(
      name: '_DashboardStore.prevMonth',
    );
    try {
      return super.prevMonth();
    } finally {
      _$_DashboardStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void nextMonth() {
    final _$actionInfo = _$_DashboardStoreActionController.startAction(
      name: '_DashboardStore.nextMonth',
    );
    try {
      return super.nextMonth();
    } finally {
      _$_DashboardStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  String toString() {
    return '''
monthLabel: ${monthLabel},
canGoNext: ${canGoNext}
    ''';
  }
}
