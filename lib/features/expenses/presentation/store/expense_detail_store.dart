import 'dart:async';

import 'package:injectable/injectable.dart';
import 'package:mobx/mobx.dart';
import 'package:money_wise/config/router/app_navigator.dart';
import 'package:money_wise/features/expenses/domain/expense_service.dart';
import 'package:money_wise/features/labels/domain/label_service.dart';
import 'package:money_wise/generated/locale_keys.g.dart';
import 'package:money_wise/shared/domain/models/expense.dart';
import 'package:money_wise/shared/domain/models/label.dart';
import 'package:rxdart/rxdart.dart';

part 'expense_detail_store.g.dart';

@injectable
// ignore: library_private_types_in_public_api
class ExpenseDetailStore = _ExpenseDetailStore with _$ExpenseDetailStore;

abstract class _ExpenseDetailStore with Store {
  _ExpenseDetailStore(this._expenseService, this._labelService, this._appNavigator) {
    _labelSub = _labelService.labels$.listen(_onLabels);
  }

  final ExpenseService _expenseService;
  final LabelService _labelService;
  final AppNavigator _appNavigator;
  late final StreamSubscription<List<Label>> _labelSub;

  final PublishSubject<String> _errors = PublishSubject();
  Stream<String> get errors$ => _errors.stream;

  @readonly
  Expense? _expense;

  @readonly
  ObservableList<Label> _labels = ObservableList();

  @readonly
  bool _isLoading = true;

  @readonly
  bool _isSaving = false;

  @readonly
  bool _isDeleting = false;

  Label? labelFor(int id) {
    for (final label in _labels) {
      if (label.id == id) return label;
    }
    return null;
  }

  Future<Label> createLabel(String name, String color) =>
      _labelService.createLabel(name, color);

  @action
  void _onLabels(List<Label> list) => _labels = ObservableList.of(list);

  @action
  Future<void> load(int id) async {
    _isLoading = true;
    _expense = await _expenseService.getExpense(id);
    _isLoading = false;
  }

  @action
  Future<void> save({
    required int amount,
    required String description,
    required int labelId,
    required DateTime date,
  }) async {
    final current = _expense;
    if (current == null) return;
    final previous = current;
    _isSaving = true;
    _expense = current.copyWith(
      amount: amount,
      description: description,
      labelId: labelId,
      date: date,
    );
    try {
      await _expenseService.updateExpense(
        id: current.id,
        amount: amount,
        description: description,
        labelId: labelId,
        date: date,
        note: current.note,
      );
    } catch (_) {
      _expense = previous;
      _errors.add(LocaleKeys.errors_update_expense_failed);
    } finally {
      _isSaving = false;
    }
  }

  @action
  Future<void> delete() async {
    final current = _expense;
    if (current == null) return;
    _isDeleting = true;
    try {
      await _expenseService.deleteExpense(current.id);
      _appNavigator.pop();
    } catch (_) {
      _isDeleting = false;
      _errors.add(LocaleKeys.errors_delete_expense_failed);
    }
  }

  void dispose() {
    _labelSub.cancel();
    _errors.close();
  }
}
