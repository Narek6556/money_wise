// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'expense_store.dart';

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic, no_leading_underscores_for_local_identifiers

mixin _$ExpenseStore on _ExpenseStore, Store {
  Computed<List<Expense>>? _$sortedExpensesComputed;

  @override
  List<Expense> get sortedExpenses =>
      (_$sortedExpensesComputed ??= Computed<List<Expense>>(
        () => super.sortedExpenses,
        name: '_ExpenseStore.sortedExpenses',
      )).value;

  late final _$_expensesAtom = Atom(
    name: '_ExpenseStore._expenses',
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
  void _onExpenses(List<Expense> list) {
    final _$actionInfo = _$_ExpenseStoreActionController.startAction(
      name: '_ExpenseStore._onExpenses',
    );
    try {
      return super._onExpenses(list);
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
  String toString() {
    return '''
sortedExpenses: ${sortedExpenses}
    ''';
  }
}
