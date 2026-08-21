// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'analytics_store.dart';

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic, no_leading_underscores_for_local_identifiers

mixin _$AnalyticsStore on _AnalyticsStore, Store {
  Computed<bool>? _$hasExpensesComputed;

  @override
  bool get hasExpenses => (_$hasExpensesComputed ??= Computed<bool>(
    () => super.hasExpenses,
    name: '_AnalyticsStore.hasExpenses',
  )).value;
  Computed<int>? _$totalExpensesComputed;

  @override
  int get totalExpenses => (_$totalExpensesComputed ??= Computed<int>(
    () => super.totalExpenses,
    name: '_AnalyticsStore.totalExpenses',
  )).value;
  Computed<int>? _$actualIncomeComputed;

  @override
  int get actualIncome => (_$actualIncomeComputed ??= Computed<int>(
    () => super.actualIncome,
    name: '_AnalyticsStore.actualIncome',
  )).value;
  Computed<bool>? _$hasActualIncomeComputed;

  @override
  bool get hasActualIncome => (_$hasActualIncomeComputed ??= Computed<bool>(
    () => super.hasActualIncome,
    name: '_AnalyticsStore.hasActualIncome',
  )).value;
  Computed<int>? _$displayIncomeComputed;

  @override
  int get displayIncome => (_$displayIncomeComputed ??= Computed<int>(
    () => super.displayIncome,
    name: '_AnalyticsStore.displayIncome',
  )).value;
  Computed<List<CategoryBreakdown>>? _$categoryBreakdownComputed;

  @override
  List<CategoryBreakdown> get categoryBreakdown =>
      (_$categoryBreakdownComputed ??= Computed<List<CategoryBreakdown>>(
        () => super.categoryBreakdown,
        name: '_AnalyticsStore.categoryBreakdown',
      )).value;

  late final _$_selectedMonthAtom = Atom(
    name: '_AnalyticsStore._selectedMonth',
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

  late final _$_expensesAtom = Atom(
    name: '_AnalyticsStore._expenses',
    context: context,
  );

  ObservableList<Expense> get expenses {
    _$_expensesAtom.reportRead();
    return super._expenses;
  }

  @override
  ObservableList<Expense> get _expenses => expenses;

  @override
  set _expenses(ObservableList<Expense> value) {
    _$_expensesAtom.reportWrite(value, super._expenses, () {
      super._expenses = value;
    });
  }

  late final _$_labelsAtom = Atom(
    name: '_AnalyticsStore._labels',
    context: context,
  );

  ObservableList<Label> get labels {
    _$_labelsAtom.reportRead();
    return super._labels;
  }

  @override
  ObservableList<Label> get _labels => labels;

  @override
  set _labels(ObservableList<Label> value) {
    _$_labelsAtom.reportWrite(value, super._labels, () {
      super._labels = value;
    });
  }

  late final _$_incomeEntriesAtom = Atom(
    name: '_AnalyticsStore._incomeEntries',
    context: context,
  );

  ObservableList<IncomeEntry> get incomeEntries {
    _$_incomeEntriesAtom.reportRead();
    return super._incomeEntries;
  }

  @override
  ObservableList<IncomeEntry> get _incomeEntries => incomeEntries;

  @override
  set _incomeEntries(ObservableList<IncomeEntry> value) {
    _$_incomeEntriesAtom.reportWrite(value, super._incomeEntries, () {
      super._incomeEntries = value;
    });
  }

  late final _$_expectedIncomeAtom = Atom(
    name: '_AnalyticsStore._expectedIncome',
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

  late final _$_savingsHistoryAtom = Atom(
    name: '_AnalyticsStore._savingsHistory',
    context: context,
  );

  ObservableList<MonthSavings> get savingsHistory {
    _$_savingsHistoryAtom.reportRead();
    return super._savingsHistory;
  }

  @override
  ObservableList<MonthSavings> get _savingsHistory => savingsHistory;

  @override
  set _savingsHistory(ObservableList<MonthSavings> value) {
    _$_savingsHistoryAtom.reportWrite(value, super._savingsHistory, () {
      super._savingsHistory = value;
    });
  }

  late final _$_selectMonthAsyncAction = AsyncAction(
    '_AnalyticsStore._selectMonth',
    context: context,
  );

  @override
  Future<void> _selectMonth(DateTime month) {
    return _$_selectMonthAsyncAction.run(() => super._selectMonth(month));
  }

  late final _$_loadSavingsHistoryAsyncAction = AsyncAction(
    '_AnalyticsStore._loadSavingsHistory',
    context: context,
  );

  @override
  Future<void> _loadSavingsHistory(DateTime anchorMonth) {
    return _$_loadSavingsHistoryAsyncAction.run(
      () => super._loadSavingsHistory(anchorMonth),
    );
  }

  late final _$_AnalyticsStoreActionController = ActionController(
    name: '_AnalyticsStore',
    context: context,
  );

  @override
  void _onExpenses(List<Expense> list) {
    final _$actionInfo = _$_AnalyticsStoreActionController.startAction(
      name: '_AnalyticsStore._onExpenses',
    );
    try {
      return super._onExpenses(list);
    } finally {
      _$_AnalyticsStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void _onLabels(List<Label> list) {
    final _$actionInfo = _$_AnalyticsStoreActionController.startAction(
      name: '_AnalyticsStore._onLabels',
    );
    try {
      return super._onLabels(list);
    } finally {
      _$_AnalyticsStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void _onIncomeEntries(List<IncomeEntry> list) {
    final _$actionInfo = _$_AnalyticsStoreActionController.startAction(
      name: '_AnalyticsStore._onIncomeEntries',
    );
    try {
      return super._onIncomeEntries(list);
    } finally {
      _$_AnalyticsStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void prevMonth() {
    final _$actionInfo = _$_AnalyticsStoreActionController.startAction(
      name: '_AnalyticsStore.prevMonth',
    );
    try {
      return super.prevMonth();
    } finally {
      _$_AnalyticsStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void nextMonth() {
    final _$actionInfo = _$_AnalyticsStoreActionController.startAction(
      name: '_AnalyticsStore.nextMonth',
    );
    try {
      return super.nextMonth();
    } finally {
      _$_AnalyticsStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void selectMonth(int year, int monthIndex) {
    final _$actionInfo = _$_AnalyticsStoreActionController.startAction(
      name: '_AnalyticsStore.selectMonth',
    );
    try {
      return super.selectMonth(year, monthIndex);
    } finally {
      _$_AnalyticsStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  String toString() {
    return '''
hasExpenses: ${hasExpenses},
totalExpenses: ${totalExpenses},
actualIncome: ${actualIncome},
hasActualIncome: ${hasActualIncome},
displayIncome: ${displayIncome},
categoryBreakdown: ${categoryBreakdown}
    ''';
  }
}
