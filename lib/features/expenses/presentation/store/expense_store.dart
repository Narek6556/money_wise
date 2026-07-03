import 'dart:async';

import 'package:injectable/injectable.dart';
import 'package:mobx/mobx.dart';
import 'package:money_wise/features/expenses/domain/expense_service.dart';
import 'package:money_wise/features/labels/domain/label_service.dart';
import 'package:money_wise/shared/domain/models/expense.dart';
import 'package:money_wise/shared/domain/models/label.dart';
import 'package:money_wise/shared/domain/models/nav_event.dart';
import 'package:rxdart/rxdart.dart';

part 'expense_store.g.dart';

@injectable
// ignore: library_private_types_in_public_api
class ExpenseStore = _ExpenseStore with _$ExpenseStore;

abstract class _ExpenseStore with Store {
  _ExpenseStore(this._service, this._labelService) {
    _expenseSub = _service.expenses$.listen(_onExpenses);
    _labelSub = _labelService.labels$.listen(_onLabels);
  }

  final ExpenseService _service;
  final LabelService _labelService;
  late final StreamSubscription<List<Expense>> _expenseSub;
  late final StreamSubscription<List<Label>> _labelSub;

  @readonly
  ObservableList<Expense> _expenses = ObservableList();

  @readonly
  ObservableList<Label> _labels = ObservableList();

  @readonly
  bool _isSaving = false;

  final PublishSubject<NavEvent> _navigation = PublishSubject();
  Stream<NavEvent> get navigation$ => _navigation.stream;

  final PublishSubject<String> _errors = PublishSubject();
  Stream<String> get errors$ => _errors.stream;

  @computed
  List<Expense> get sortedExpenses =>
      _expenses.toList()..sort((a, b) => b.date.compareTo(a.date));

  Label? labelFor(int id) {
    for (final label in _labels) {
      if (label.id == id) return label;
    }
    return null;
  }

  @action
  void _onExpenses(List<Expense> list) => _expenses = ObservableList.of(list);

  @action
  void _onLabels(List<Label> list) => _labels = ObservableList.of(list);

  void openAddExpense() => _navigation.add(const NavEvent.openAddExpense());

  void openExpenseDetail(int id) =>
      _navigation.add(NavEvent.openExpenseDetail(id));

  @action
  Future<void> deleteExpense(int id) async {
    final previous = ObservableList.of(_expenses);
    _expenses = ObservableList.of(_expenses.where((e) => e.id != id));
    try {
      await _service.deleteExpense(id);
    } catch (_) {
      _expenses = previous;
      _errors.add('Failed to delete expense. Please try again.');
    }
  }

  @action
  Future<void> addExpense({
    required int amount,
    required String description,
    required int labelId,
    required DateTime date,
  }) async {
    _isSaving = true;
    try {
      await _service.addExpense(
        amount: amount,
        description: description,
        labelId: labelId,
        date: date,
      );
      _navigation.add(const NavEvent.pop());
    } catch (_) {
      _errors.add('Failed to add expense. Please try again.');
    } finally {
      _isSaving = false;
    }
  }

  void dispose() {
    _expenseSub.cancel();
    _labelSub.cancel();
    _navigation.close();
    _errors.close();
  }
}
