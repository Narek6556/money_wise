// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'expense_store.dart';

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic, no_leading_underscores_for_local_identifiers

mixin _$ExpenseStore on _ExpenseStore, Store {
  Computed<bool>? _$hasExpensesComputed;

  @override
  bool get hasExpenses => (_$hasExpensesComputed ??= Computed<bool>(
    () => super.hasExpenses,
    name: '_ExpenseStore.hasExpenses',
  )).value;
  Computed<List<Label>>? _$filterLabelsComputed;

  @override
  List<Label> get filterLabels =>
      (_$filterLabelsComputed ??= Computed<List<Label>>(
        () => super.filterLabels,
        name: '_ExpenseStore.filterLabels',
      )).value;
  Computed<List<Expense>>? _$filteredExpensesComputed;

  @override
  List<Expense> get filteredExpenses =>
      (_$filteredExpensesComputed ??= Computed<List<Expense>>(
        () => super.filteredExpenses,
        name: '_ExpenseStore.filteredExpenses',
      )).value;
  Computed<List<ExpenseGroup>>? _$groupedExpensesComputed;

  @override
  List<ExpenseGroup> get groupedExpenses =>
      (_$groupedExpensesComputed ??= Computed<List<ExpenseGroup>>(
        () => super.groupedExpenses,
        name: '_ExpenseStore.groupedExpenses',
      )).value;
  Computed<int>? _$periodTotalComputed;

  @override
  int get periodTotal => (_$periodTotalComputed ??= Computed<int>(
    () => super.periodTotal,
    name: '_ExpenseStore.periodTotal',
  )).value;
  Computed<int>? _$stripYearComputed;

  @override
  int get stripYear => (_$stripYearComputed ??= Computed<int>(
    () => super.stripYear,
    name: '_ExpenseStore.stripYear',
  )).value;
  Computed<int>? _$stripItemCountComputed;

  @override
  int get stripItemCount => (_$stripItemCountComputed ??= Computed<int>(
    () => super.stripItemCount,
    name: '_ExpenseStore.stripItemCount',
  )).value;
  Computed<int>? _$stripSelectedIndexComputed;

  @override
  int get stripSelectedIndex => (_$stripSelectedIndexComputed ??= Computed<int>(
    () => super.stripSelectedIndex,
    name: '_ExpenseStore.stripSelectedIndex',
  )).value;
  Computed<Map<int, int>>? _$stripTotalsComputed;

  @override
  Map<int, int> get stripTotals =>
      (_$stripTotalsComputed ??= Computed<Map<int, int>>(
        () => super.stripTotals,
        name: '_ExpenseStore.stripTotals',
      )).value;
  Computed<bool>? _$isCurrentPeriodComputed;

  @override
  bool get isCurrentPeriod => (_$isCurrentPeriodComputed ??= Computed<bool>(
    () => super.isCurrentPeriod,
    name: '_ExpenseStore.isCurrentPeriod',
  )).value;
  Computed<DateTime>? _$newExpenseDateComputed;

  @override
  DateTime get newExpenseDate =>
      (_$newExpenseDateComputed ??= Computed<DateTime>(
        () => super.newExpenseDate,
        name: '_ExpenseStore.newExpenseDate',
      )).value;

  late final _$_periodAtom = Atom(
    name: '_ExpenseStore._period',
    context: context,
  );

  ExpensePeriod get period {
    _$_periodAtom.reportRead();
    return super._period;
  }

  @override
  ExpensePeriod get _period => period;

  @override
  set _period(ExpensePeriod value) {
    _$_periodAtom.reportWrite(value, super._period, () {
      super._period = value;
    });
  }

  late final _$_selectedDayAtom = Atom(
    name: '_ExpenseStore._selectedDay',
    context: context,
  );

  DateTime get selectedDay {
    _$_selectedDayAtom.reportRead();
    return super._selectedDay;
  }

  @override
  DateTime get _selectedDay => selectedDay;

  @override
  set _selectedDay(DateTime value) {
    _$_selectedDayAtom.reportWrite(value, super._selectedDay, () {
      super._selectedDay = value;
    });
  }

  late final _$_selectedWeekStartAtom = Atom(
    name: '_ExpenseStore._selectedWeekStart',
    context: context,
  );

  DateTime get selectedWeekStart {
    _$_selectedWeekStartAtom.reportRead();
    return super._selectedWeekStart;
  }

  @override
  DateTime get _selectedWeekStart => selectedWeekStart;

  @override
  set _selectedWeekStart(DateTime value) {
    _$_selectedWeekStartAtom.reportWrite(value, super._selectedWeekStart, () {
      super._selectedWeekStart = value;
    });
  }

  late final _$_selectedMonthAtom = Atom(
    name: '_ExpenseStore._selectedMonth',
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

  late final _$_periodExpensesAtom = Atom(
    name: '_ExpenseStore._periodExpenses',
    context: context,
  );

  ObservableList<Expense> get periodExpenses {
    _$_periodExpensesAtom.reportRead();
    return super._periodExpenses;
  }

  @override
  ObservableList<Expense> get _periodExpenses => periodExpenses;

  @override
  set _periodExpenses(ObservableList<Expense> value) {
    _$_periodExpensesAtom.reportWrite(value, super._periodExpenses, () {
      super._periodExpenses = value;
    });
  }

  late final _$_yearExpensesAtom = Atom(
    name: '_ExpenseStore._yearExpenses',
    context: context,
  );

  ObservableList<Expense> get yearExpenses {
    _$_yearExpensesAtom.reportRead();
    return super._yearExpenses;
  }

  @override
  ObservableList<Expense> get _yearExpenses => yearExpenses;

  @override
  set _yearExpenses(ObservableList<Expense> value) {
    _$_yearExpensesAtom.reportWrite(value, super._yearExpenses, () {
      super._yearExpenses = value;
    });
  }

  late final _$_labelsAtom = Atom(
    name: '_ExpenseStore._labels',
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

  late final _$_isSavingAtom = Atom(
    name: '_ExpenseStore._isSaving',
    context: context,
  );

  bool get isSaving {
    _$_isSavingAtom.reportRead();
    return super._isSaving;
  }

  @override
  bool get _isSaving => isSaving;

  @override
  set _isSaving(bool value) {
    _$_isSavingAtom.reportWrite(value, super._isSaving, () {
      super._isSaving = value;
    });
  }

  late final _$_activeLabelIdAtom = Atom(
    name: '_ExpenseStore._activeLabelId',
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

  late final _$deleteExpenseAsyncAction = AsyncAction(
    '_ExpenseStore.deleteExpense',
    context: context,
  );

  @override
  Future<void> deleteExpense(int id) {
    return _$deleteExpenseAsyncAction.run(() => super.deleteExpense(id));
  }

  late final _$addExpenseAsyncAction = AsyncAction(
    '_ExpenseStore.addExpense',
    context: context,
  );

  @override
  Future<void> addExpense({
    required int amount,
    required String description,
    required int labelId,
    required DateTime date,
  }) {
    return _$addExpenseAsyncAction.run(
      () => super.addExpense(
        amount: amount,
        description: description,
        labelId: labelId,
        date: date,
      ),
    );
  }

  late final _$_ExpenseStoreActionController = ActionController(
    name: '_ExpenseStore',
    context: context,
  );

  @override
  void selectStripIndex(int index) {
    final _$actionInfo = _$_ExpenseStoreActionController.startAction(
      name: '_ExpenseStore.selectStripIndex',
    );
    try {
      return super.selectStripIndex(index);
    } finally {
      _$_ExpenseStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void jumpToToday() {
    final _$actionInfo = _$_ExpenseStoreActionController.startAction(
      name: '_ExpenseStore.jumpToToday',
    );
    try {
      return super.jumpToToday();
    } finally {
      _$_ExpenseStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void _onPeriodExpenses(List<Expense> list) {
    final _$actionInfo = _$_ExpenseStoreActionController.startAction(
      name: '_ExpenseStore._onPeriodExpenses',
    );
    try {
      return super._onPeriodExpenses(list);
    } finally {
      _$_ExpenseStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void _onYearExpenses(List<Expense> list) {
    final _$actionInfo = _$_ExpenseStoreActionController.startAction(
      name: '_ExpenseStore._onYearExpenses',
    );
    try {
      return super._onYearExpenses(list);
    } finally {
      _$_ExpenseStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void _onLabels(List<Label> list) {
    final _$actionInfo = _$_ExpenseStoreActionController.startAction(
      name: '_ExpenseStore._onLabels',
    );
    try {
      return super._onLabels(list);
    } finally {
      _$_ExpenseStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void setPeriod(ExpensePeriod period) {
    final _$actionInfo = _$_ExpenseStoreActionController.startAction(
      name: '_ExpenseStore.setPeriod',
    );
    try {
      return super.setPeriod(period);
    } finally {
      _$_ExpenseStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void previous() {
    final _$actionInfo = _$_ExpenseStoreActionController.startAction(
      name: '_ExpenseStore.previous',
    );
    try {
      return super.previous();
    } finally {
      _$_ExpenseStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void next() {
    final _$actionInfo = _$_ExpenseStoreActionController.startAction(
      name: '_ExpenseStore.next',
    );
    try {
      return super.next();
    } finally {
      _$_ExpenseStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void jumpToMonth(int year, int monthIndex) {
    final _$actionInfo = _$_ExpenseStoreActionController.startAction(
      name: '_ExpenseStore.jumpToMonth',
    );
    try {
      return super.jumpToMonth(year, monthIndex);
    } finally {
      _$_ExpenseStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void jumpToDay(DateTime day) {
    final _$actionInfo = _$_ExpenseStoreActionController.startAction(
      name: '_ExpenseStore.jumpToDay',
    );
    try {
      return super.jumpToDay(day);
    } finally {
      _$_ExpenseStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void jumpToWeek(DateTime anyDayInWeek) {
    final _$actionInfo = _$_ExpenseStoreActionController.startAction(
      name: '_ExpenseStore.jumpToWeek',
    );
    try {
      return super.jumpToWeek(anyDayInWeek);
    } finally {
      _$_ExpenseStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void selectLabel(int? labelId) {
    final _$actionInfo = _$_ExpenseStoreActionController.startAction(
      name: '_ExpenseStore.selectLabel',
    );
    try {
      return super.selectLabel(labelId);
    } finally {
      _$_ExpenseStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  String toString() {
    return '''
hasExpenses: ${hasExpenses},
filterLabels: ${filterLabels},
filteredExpenses: ${filteredExpenses},
groupedExpenses: ${groupedExpenses},
periodTotal: ${periodTotal},
stripYear: ${stripYear},
stripItemCount: ${stripItemCount},
stripSelectedIndex: ${stripSelectedIndex},
stripTotals: ${stripTotals},
isCurrentPeriod: ${isCurrentPeriod},
newExpenseDate: ${newExpenseDate}
    ''';
  }
}
