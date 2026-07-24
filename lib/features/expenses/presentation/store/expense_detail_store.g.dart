// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'expense_detail_store.dart';

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic, no_leading_underscores_for_local_identifiers

mixin _$ExpenseDetailStore on _ExpenseDetailStore, Store {
  late final _$_expenseAtom = Atom(
    name: '_ExpenseDetailStore._expense',
    context: context,
  );

  Expense? get expense {
    _$_expenseAtom.reportRead();
    return super._expense;
  }

  @override
  Expense? get _expense => expense;

  @override
  set _expense(Expense? value) {
    _$_expenseAtom.reportWrite(value, super._expense, () {
      super._expense = value;
    });
  }

  late final _$_labelsAtom = Atom(
    name: '_ExpenseDetailStore._labels',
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

  late final _$_isLoadingAtom = Atom(
    name: '_ExpenseDetailStore._isLoading',
    context: context,
  );

  bool get isLoading {
    _$_isLoadingAtom.reportRead();
    return super._isLoading;
  }

  @override
  bool get _isLoading => isLoading;

  @override
  set _isLoading(bool value) {
    _$_isLoadingAtom.reportWrite(value, super._isLoading, () {
      super._isLoading = value;
    });
  }

  late final _$_isSavingAtom = Atom(
    name: '_ExpenseDetailStore._isSaving',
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

  late final _$_isDeletingAtom = Atom(
    name: '_ExpenseDetailStore._isDeleting',
    context: context,
  );

  bool get isDeleting {
    _$_isDeletingAtom.reportRead();
    return super._isDeleting;
  }

  @override
  bool get _isDeleting => isDeleting;

  @override
  set _isDeleting(bool value) {
    _$_isDeletingAtom.reportWrite(value, super._isDeleting, () {
      super._isDeleting = value;
    });
  }

  late final _$loadAsyncAction = AsyncAction(
    '_ExpenseDetailStore.load',
    context: context,
  );

  @override
  Future<void> load(int id) {
    return _$loadAsyncAction.run(() => super.load(id));
  }

  late final _$saveAsyncAction = AsyncAction(
    '_ExpenseDetailStore.save',
    context: context,
  );

  @override
  Future<void> save({
    required int amount,
    required String description,
    required int labelId,
    required DateTime date,
  }) {
    return _$saveAsyncAction.run(
      () => super.save(
        amount: amount,
        description: description,
        labelId: labelId,
        date: date,
      ),
    );
  }

  late final _$deleteAsyncAction = AsyncAction(
    '_ExpenseDetailStore.delete',
    context: context,
  );

  @override
  Future<void> delete() {
    return _$deleteAsyncAction.run(() => super.delete());
  }

  late final _$_ExpenseDetailStoreActionController = ActionController(
    name: '_ExpenseDetailStore',
    context: context,
  );

  @override
  void _onLabels(List<Label> list) {
    final _$actionInfo = _$_ExpenseDetailStoreActionController.startAction(
      name: '_ExpenseDetailStore._onLabels',
    );
    try {
      return super._onLabels(list);
    } finally {
      _$_ExpenseDetailStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  String toString() {
    return '''

    ''';
  }
}
