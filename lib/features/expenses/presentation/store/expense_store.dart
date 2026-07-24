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

/// Which range the Expenses list is currently filtered to.
enum ExpensePeriod { day, week, month }

/// One date-grouped section of the filtered expense list.
class ExpenseGroup {
  const ExpenseGroup(this.date, this.expenses);

  final DateTime date;
  final List<Expense> expenses;
}

@injectable
// ignore: library_private_types_in_public_api
class ExpenseStore = _ExpenseStore with _$ExpenseStore;

abstract class _ExpenseStore with Store {
  _ExpenseStore(this._service, this._labelService) {
    _bindRange();
    _labelSub = _labelService.labels$.listen(_onLabels);
  }

  final ExpenseService _service;
  final LabelService _labelService;
  StreamSubscription<List<Expense>>? _periodSub;
  late final StreamSubscription<List<Label>> _labelSub;

  final PublishSubject<NavEvent> _navigation = PublishSubject();
  Stream<NavEvent> get navigation$ => _navigation.stream;

  final PublishSubject<String> _errors = PublishSubject();
  Stream<String> get errors$ => _errors.stream;

  static DateTime _dateOnly(DateTime date) =>
      DateTime(date.year, date.month, date.day);

  static DateTime _weekStartFor(DateTime date) {
    final truncated = _dateOnly(date);
    return truncated.subtract(Duration(days: truncated.weekday % 7));
  }

  @readonly
  ExpensePeriod _period = ExpensePeriod.month;

  @readonly
  DateTime _selectedDay = _dateOnly(DateTime.now());

  @readonly
  DateTime _selectedWeekStart = _weekStartFor(DateTime.now());

  @readonly
  DateTime _selectedMonth = DateTime(DateTime.now().year, DateTime.now().month);

  @readonly
  ObservableList<Expense> _periodExpenses = ObservableList();

  @readonly
  ObservableList<Label> _labels = ObservableList();

  @readonly
  bool _isSaving = false;

  @readonly
  int? _activeLabelId;

  @computed
  bool get hasExpenses => _periodExpenses.isNotEmpty;

  /// Labels present in the current period's expenses, ordered by descending
  /// spend — same convention as the Dashboard's recent-expenses filter.
  @computed
  List<Label> get filterLabels {
    final totals = <int, int>{};
    for (final e in _periodExpenses) {
      totals[e.labelId] = (totals[e.labelId] ?? 0) + e.amount;
    }
    final present = _labels.where((l) => totals.containsKey(l.id)).toList()
      ..sort((a, b) => totals[b.id]!.compareTo(totals[a.id]!));
    return present;
  }

  @computed
  List<Expense> get filteredExpenses {
    final filtered = _activeLabelId == null
        ? _periodExpenses.toList()
        : _periodExpenses.where((e) => e.labelId == _activeLabelId).toList();
    filtered.sort((a, b) => b.date.compareTo(a.date));
    return filtered;
  }

  @computed
  List<ExpenseGroup> get groupedExpenses {
    final groups = <DateTime, List<Expense>>{};
    for (final e in filteredExpenses) {
      final key = _dateOnly(e.date);
      (groups[key] ??= []).add(e);
    }
    return [
      for (final entry in groups.entries) ExpenseGroup(entry.key, entry.value),
    ];
  }

  @computed
  int get periodTotal => filteredExpenses.fold(0, (sum, e) => sum + e.amount);

  Future<Label> createLabel(String name, String color) =>
      _labelService.createLabel(name, color);

  Label? labelFor(int id) {
    for (final label in _labels) {
      if (label.id == id) return label;
    }
    return null;
  }

  @action
  void _onPeriodExpenses(List<Expense> list) =>
      _periodExpenses = ObservableList.of(list);

  @action
  void _onLabels(List<Label> list) => _labels = ObservableList.of(list);

  void _bindRange() {
    final DateTime start;
    final DateTime end;
    switch (_period) {
      case ExpensePeriod.day:
        start = _selectedDay;
        end = start.add(const Duration(days: 1));
      case ExpensePeriod.week:
        start = _selectedWeekStart;
        end = start.add(const Duration(days: 7));
      case ExpensePeriod.month:
        start = _selectedMonth;
        end = DateTime(start.year, start.month + 1);
    }
    _periodSub?.cancel();
    _periodSub = _service.watchByRange(start, end).listen(_onPeriodExpenses);
  }

  @action
  void setPeriod(ExpensePeriod period) {
    if (_period == period) return;
    _period = period;
    _bindRange();
  }

  @action
  void previous() {
    switch (_period) {
      case ExpensePeriod.day:
        _selectedDay = _selectedDay.subtract(const Duration(days: 1));
      case ExpensePeriod.week:
        _selectedWeekStart =
            _selectedWeekStart.subtract(const Duration(days: 7));
      case ExpensePeriod.month:
        _selectedMonth =
            DateTime(_selectedMonth.year, _selectedMonth.month - 1);
    }
    _bindRange();
  }

  @action
  void next() {
    switch (_period) {
      case ExpensePeriod.day:
        _selectedDay = _selectedDay.add(const Duration(days: 1));
      case ExpensePeriod.week:
        _selectedWeekStart = _selectedWeekStart.add(const Duration(days: 7));
      case ExpensePeriod.month:
        _selectedMonth =
            DateTime(_selectedMonth.year, _selectedMonth.month + 1);
    }
    _bindRange();
  }

  @action
  void jumpToMonth(int year, int monthIndex) {
    _selectedMonth = DateTime(year, monthIndex + 1);
    _bindRange();
  }

  @action
  void jumpToDay(DateTime day) {
    _selectedDay = _dateOnly(day);
    _bindRange();
  }

  @action
  void jumpToWeek(DateTime anyDayInWeek) {
    _selectedWeekStart = _weekStartFor(anyDayInWeek);
    _bindRange();
  }

  @action
  void selectLabel(int? labelId) =>
      _activeLabelId = _activeLabelId == labelId ? null : labelId;

  void openAddExpense() => _navigation.add(const NavEvent.openAddExpense());

  void openExpenseDetail(int id) =>
      _navigation.add(NavEvent.openExpenseDetail(id));

  @action
  Future<void> deleteExpense(int id) async {
    final previous = ObservableList.of(_periodExpenses);
    _periodExpenses =
        ObservableList.of(_periodExpenses.where((e) => e.id != id));
    try {
      await _service.deleteExpense(id);
    } catch (_) {
      _periodExpenses = previous;
      _errors.add('errors.deleteExpenseFailed');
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
      _errors.add('errors.addExpenseFailed');
    } finally {
      _isSaving = false;
    }
  }

  void dispose() {
    _periodSub?.cancel();
    _labelSub.cancel();
    _navigation.close();
    _errors.close();
  }
}
