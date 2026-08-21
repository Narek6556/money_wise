import 'dart:async';

import 'package:injectable/injectable.dart';
import 'package:mobx/mobx.dart';
import 'package:money_wise/config/router/app_navigator.dart';
import 'package:money_wise/features/expenses/domain/expense_service.dart';
import 'package:money_wise/features/labels/domain/label_service.dart';
import 'package:money_wise/generated/locale_keys.g.dart';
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

  int get total => expenses.fold(0, (sum, e) => sum + e.amount);
}

@injectable
// ignore: library_private_types_in_public_api
class ExpenseStore = _ExpenseStore with _$ExpenseStore;

abstract class _ExpenseStore with Store {
  _ExpenseStore(this._service, this._labelService, this._appNavigator) {
    _bindRange();
    _labelSub = _labelService.labels$.listen(_onLabels);
  }

  final ExpenseService _service;
  final LabelService _labelService;
  final AppNavigator _appNavigator;
  StreamSubscription<List<Expense>>? _periodSub;
  StreamSubscription<List<Expense>>? _yearSub;
  late final StreamSubscription<List<Label>> _labelSub;

  /// Year the [_yearExpenses] subscription currently covers, so switching
  /// between months of the same year doesn't re-subscribe.
  int? _boundYear;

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

  /// The Sunday on or before Jan 1, i.e. the start of the year's first week.
  static DateTime _firstWeekStartOf(int year) =>
      _weekStartFor(DateTime(year, 1, 1));

  /// Whole days from [from] to [to], immune to the hour that daylight saving
  /// adds or removes from a calendar day.
  static int _daysBetween(DateTime from, DateTime to) =>
      (_dateOnly(to).difference(_dateOnly(from)).inHours / 24).round();

  @readonly
  ExpensePeriod _period = ExpensePeriod.day;

  @readonly
  DateTime _selectedDay = _dateOnly(DateTime.now());

  @readonly
  DateTime _selectedWeekStart = _weekStartFor(DateTime.now());

  @readonly
  DateTime _selectedMonth = DateTime(DateTime.now().year, DateTime.now().month);

  @readonly
  ObservableList<Expense> _periodExpenses = ObservableList();

  /// Every expense in the year the strip spans. Backs the per-cell totals —
  /// the strip shows what was spent in *each* day/week/month, not just the
  /// selected one, so it needs more than [_periodExpenses].
  @readonly
  ObservableList<Expense> _yearExpenses = ObservableList();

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

  // --- Period strip -------------------------------------------------------
  //
  // The strip lays one year out along a single axis, one cell per day, week
  // or month depending on [period]. Index 0 is the first cell of that year.

  /// The year the strip currently spans. For weeks it's the year the *middle*
  /// of the selected week falls in, so a week straddling New Year belongs to
  /// whichever year owns most of it.
  @computed
  int get stripYear {
    switch (_period) {
      case ExpensePeriod.day:
        return _selectedDay.year;
      case ExpensePeriod.week:
        return _selectedWeekStart.add(const Duration(days: 3)).year;
      case ExpensePeriod.month:
        return _selectedMonth.year;
    }
  }

  @computed
  int get stripItemCount {
    final year = stripYear;
    switch (_period) {
      case ExpensePeriod.day:
        return _daysBetween(DateTime(year, 1, 1), DateTime(year + 1, 1, 1));
      case ExpensePeriod.week:
        return _daysBetween(
              _firstWeekStartOf(year),
              DateTime(year, 12, 31),
            ) ~/
            7 +
            1;
      case ExpensePeriod.month:
        return 12;
    }
  }

  @computed
  int get stripSelectedIndex =>
      _stripIndexFor(switch (_period) {
        ExpensePeriod.day => _selectedDay,
        ExpensePeriod.week => _selectedWeekStart,
        ExpensePeriod.month => _selectedMonth,
      }).clamp(0, stripItemCount - 1);

  /// The date the cell at [index] stands for — the day itself, the week's
  /// Sunday, or the first of the month.
  DateTime stripDateAt(int index) {
    final year = stripYear;
    switch (_period) {
      case ExpensePeriod.day:
        return DateTime(year, 1, 1 + index);
      case ExpensePeriod.week:
        final first = _firstWeekStartOf(year);
        return DateTime(first.year, first.month, first.day + index * 7);
      case ExpensePeriod.month:
        return DateTime(year, index + 1);
    }
  }

  /// Which cell [date] belongs to. May fall outside `0..stripItemCount` for
  /// dates just outside the strip's year.
  int _stripIndexFor(DateTime date) {
    final year = stripYear;
    switch (_period) {
      case ExpensePeriod.day:
        return _daysBetween(DateTime(year, 1, 1), date);
      case ExpensePeriod.week:
        return _daysBetween(_firstWeekStartOf(year), date) ~/ 7;
      case ExpensePeriod.month:
        return date.year == year ? date.month - 1 : -1;
    }
  }

  /// Amount spent per strip cell, keyed by index. Cells with nothing spent
  /// are absent rather than zero.
  @computed
  Map<int, int> get stripTotals {
    final count = stripItemCount;
    final totals = <int, int>{};
    for (final expense in _yearExpenses) {
      final index = _stripIndexFor(expense.date);
      if (index < 0 || index >= count) continue;
      totals[index] = (totals[index] ?? 0) + expense.amount;
    }
    return totals;
  }

  /// Whether the selected cell is the one containing today — drives the
  /// "jump back to now" affordance.
  @computed
  bool get isCurrentPeriod =>
      stripSelectedIndex == _stripIndexFor(_dateOnly(DateTime.now()));

  /// The date a new expense should start on. Adding one while looking at a
  /// particular day means adding it *to that day*, so the form opens on the
  /// selected range rather than on today. For a week or month, today is the
  /// better guess whenever it falls inside the range being viewed; otherwise
  /// the range's first day.
  @computed
  DateTime get newExpenseDate {
    final today = _dateOnly(DateTime.now());
    switch (_period) {
      case ExpensePeriod.day:
        return _selectedDay;
      case ExpensePeriod.week:
        final end = _selectedWeekStart.add(const Duration(days: 6));
        final withinWeek =
            !today.isBefore(_selectedWeekStart) && !today.isAfter(end);
        return withinWeek ? today : _selectedWeekStart;
      case ExpensePeriod.month:
        final withinMonth =
            today.year == _selectedMonth.year &&
            today.month == _selectedMonth.month;
        return withinMonth ? today : _selectedMonth;
    }
  }

  @action
  void selectStripIndex(int index) {
    final date = stripDateAt(index);
    switch (_period) {
      case ExpensePeriod.day:
        jumpToDay(date);
      case ExpensePeriod.week:
        jumpToWeek(date);
      case ExpensePeriod.month:
        jumpToMonth(date.year, date.month - 1);
    }
  }

  @action
  void jumpToToday() {
    final now = _dateOnly(DateTime.now());
    switch (_period) {
      case ExpensePeriod.day:
        jumpToDay(now);
      case ExpensePeriod.week:
        jumpToWeek(now);
      case ExpensePeriod.month:
        jumpToMonth(now.year, now.month - 1);
    }
  }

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
  void _onYearExpenses(List<Expense> list) {
    _yearExpenses = ObservableList.of(list);
  }

  /// Re-subscribes the strip's year-wide feed when the strip moves to a year
  /// it isn't already covering. Runs a week wide on either side so the first
  /// and last week cells — which reach into the neighbouring years — still
  /// total correctly.
  void _bindYear() {
    final year = stripYear;
    if (year == _boundYear) return;
    _boundYear = year;
    _yearSub?.cancel();
    _yearSub = _service
        .watchByRange(_firstWeekStartOf(year), DateTime(year + 1, 1, 8))
        .listen(_onYearExpenses);
  }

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
    _bindYear();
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

    final approved = await _appNavigator.showUndoDeleteToast(
      LocaleKeys.expenses_delete_pending,
    );
    if (!approved) {
      _periodExpenses = previous;
      return;
    }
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
    _yearSub?.cancel();
    _labelSub.cancel();
    _navigation.close();
    _errors.close();
  }
}
