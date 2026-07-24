// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'dashboard_store.dart';

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic, no_leading_underscores_for_local_identifiers

mixin _$DashboardStore on _DashboardStore, Store {
  Computed<bool>? _$isFutureMonthComputed;

  @override
  bool get isFutureMonth => (_$isFutureMonthComputed ??= Computed<bool>(
    () => super.isFutureMonth,
    name: '_DashboardStore.isFutureMonth',
  )).value;
  Computed<int>? _$totalExpensesComputed;

  @override
  int get totalExpenses => (_$totalExpensesComputed ??= Computed<int>(
    () => super.totalExpenses,
    name: '_DashboardStore.totalExpenses',
  )).value;
  Computed<int>? _$actualIncomeComputed;

  @override
  int get actualIncome => (_$actualIncomeComputed ??= Computed<int>(
    () => super.actualIncome,
    name: '_DashboardStore.actualIncome',
  )).value;
  Computed<bool>? _$hasActualIncomeComputed;

  @override
  bool get hasActualIncome => (_$hasActualIncomeComputed ??= Computed<bool>(
    () => super.hasActualIncome,
    name: '_DashboardStore.hasActualIncome',
  )).value;
  Computed<bool>? _$hasExpensesComputed;

  @override
  bool get hasExpenses => (_$hasExpensesComputed ??= Computed<bool>(
    () => super.hasExpenses,
    name: '_DashboardStore.hasExpenses',
  )).value;
  Computed<int>? _$savingsComputed;

  @override
  int get savings => (_$savingsComputed ??= Computed<int>(
    () => super.savings,
    name: '_DashboardStore.savings',
  )).value;
  Computed<bool>? _$savingsIsEstimatedComputed;

  @override
  bool get savingsIsEstimated =>
      (_$savingsIsEstimatedComputed ??= Computed<bool>(
        () => super.savingsIsEstimated,
        name: '_DashboardStore.savingsIsEstimated',
      )).value;
  Computed<SavingsStatus>? _$savingsStatusComputed;

  @override
  SavingsStatus get savingsStatus =>
      (_$savingsStatusComputed ??= Computed<SavingsStatus>(
        () => super.savingsStatus,
        name: '_DashboardStore.savingsStatus',
      )).value;
  Computed<int>? _$savingsRatePctComputed;

  @override
  int get savingsRatePct => (_$savingsRatePctComputed ??= Computed<int>(
    () => super.savingsRatePct,
    name: '_DashboardStore.savingsRatePct',
  )).value;
  Computed<double>? _$goalProgressComputed;

  @override
  double get goalProgress => (_$goalProgressComputed ??= Computed<double>(
    () => super.goalProgress,
    name: '_DashboardStore.goalProgress',
  )).value;
  Computed<List<Label>>? _$filterLabelsComputed;

  @override
  List<Label> get filterLabels =>
      (_$filterLabelsComputed ??= Computed<List<Label>>(
        () => super.filterLabels,
        name: '_DashboardStore.filterLabels',
      )).value;
  Computed<List<Expense>>? _$recentExpensesComputed;

  @override
  List<Expense> get recentExpenses =>
      (_$recentExpensesComputed ??= Computed<List<Expense>>(
        () => super.recentExpenses,
        name: '_DashboardStore.recentExpenses',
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

  late final _$_expensesAtom = Atom(
    name: '_DashboardStore._expenses',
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
    name: '_DashboardStore._labels',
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
    name: '_DashboardStore._incomeEntries',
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

  late final _$_savingsGoalAtom = Atom(
    name: '_DashboardStore._savingsGoal',
    context: context,
  );

  int? get savingsGoal {
    _$_savingsGoalAtom.reportRead();
    return super._savingsGoal;
  }

  @override
  int? get _savingsGoal => savingsGoal;

  @override
  set _savingsGoal(int? value) {
    _$_savingsGoalAtom.reportWrite(value, super._savingsGoal, () {
      super._savingsGoal = value;
    });
  }

  late final _$_activeLabelIdAtom = Atom(
    name: '_DashboardStore._activeLabelId',
    context: context,
  );

  int? get activeLabelId {
    _$_activeLabelIdAtom.reportRead();
    return super._activeLabelId;
  }

  @override
  int? get _activeLabelId => activeLabelId;

  @override
  set _activeLabelId(int? value) {
    _$_activeLabelIdAtom.reportWrite(value, super._activeLabelId, () {
      super._activeLabelId = value;
    });
  }

  late final _$_selectMonthAsyncAction = AsyncAction(
    '_DashboardStore._selectMonth',
    context: context,
  );

  @override
  Future<void> _selectMonth(DateTime month) {
    return _$_selectMonthAsyncAction.run(() => super._selectMonth(month));
  }

  late final _$setExpectedIncomeAsyncAction = AsyncAction(
    '_DashboardStore.setExpectedIncome',
    context: context,
  );

  @override
  Future<void> setExpectedIncome({
    required DateTime month,
    required int amount,
  }) {
    return _$setExpectedIncomeAsyncAction.run(
      () => super.setExpectedIncome(month: month, amount: amount),
    );
  }

  late final _$setSavingsGoalAsyncAction = AsyncAction(
    '_DashboardStore.setSavingsGoal',
    context: context,
  );

  @override
  Future<void> setSavingsGoal(int amount) {
    return _$setSavingsGoalAsyncAction.run(() => super.setSavingsGoal(amount));
  }

  late final _$removeIncomeEntryAsyncAction = AsyncAction(
    '_DashboardStore.removeIncomeEntry',
    context: context,
  );

  @override
  Future<void> removeIncomeEntry(int id) {
    return _$removeIncomeEntryAsyncAction.run(
      () => super.removeIncomeEntry(id),
    );
  }

  late final _$deleteExpenseAsyncAction = AsyncAction(
    '_DashboardStore.deleteExpense',
    context: context,
  );

  @override
  Future<void> deleteExpense(int id) {
    return _$deleteExpenseAsyncAction.run(() => super.deleteExpense(id));
  }

  late final _$_DashboardStoreActionController = ActionController(
    name: '_DashboardStore',
    context: context,
  );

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
  void _onLabels(List<Label> list) {
    final _$actionInfo = _$_DashboardStoreActionController.startAction(
      name: '_DashboardStore._onLabels',
    );
    try {
      return super._onLabels(list);
    } finally {
      _$_DashboardStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void _onIncomeEntries(List<IncomeEntry> list) {
    final _$actionInfo = _$_DashboardStoreActionController.startAction(
      name: '_DashboardStore._onIncomeEntries',
    );
    try {
      return super._onIncomeEntries(list);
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
  void selectMonth(int year, int monthIndex) {
    final _$actionInfo = _$_DashboardStoreActionController.startAction(
      name: '_DashboardStore.selectMonth',
    );
    try {
      return super.selectMonth(year, monthIndex);
    } finally {
      _$_DashboardStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void selectLabel(int? labelId) {
    final _$actionInfo = _$_DashboardStoreActionController.startAction(
      name: '_DashboardStore.selectLabel',
    );
    try {
      return super.selectLabel(labelId);
    } finally {
      _$_DashboardStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  String toString() {
    return '''
isFutureMonth: ${isFutureMonth},
totalExpenses: ${totalExpenses},
actualIncome: ${actualIncome},
hasActualIncome: ${hasActualIncome},
hasExpenses: ${hasExpenses},
savings: ${savings},
savingsIsEstimated: ${savingsIsEstimated},
savingsStatus: ${savingsStatus},
savingsRatePct: ${savingsRatePct},
goalProgress: ${goalProgress},
filterLabels: ${filterLabels},
recentExpenses: ${recentExpenses}
    ''';
  }
}
