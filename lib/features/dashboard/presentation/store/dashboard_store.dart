import 'dart:async';

import 'package:injectable/injectable.dart';
import 'package:mobx/mobx.dart';
import 'package:money_wise/config/router/app_navigator.dart';
import 'package:money_wise/config/router/app_router.gr.dart';
import 'package:money_wise/features/expenses/domain/expense_service.dart';
import 'package:money_wise/features/income/domain/use_cases/add_income_entry_use_case.dart';
import 'package:money_wise/features/income/domain/use_cases/get_monthly_income_use_case.dart';
import 'package:money_wise/features/income/domain/use_cases/remove_income_entry_use_case.dart';
import 'package:money_wise/features/income/domain/use_cases/set_expected_income_use_case.dart';
import 'package:money_wise/features/income/domain/use_cases/set_savings_goal_use_case.dart';
import 'package:money_wise/features/income/domain/use_cases/watch_income_entries_use_case.dart';
import 'package:money_wise/features/income/presentation/widgets/add_income_entry_sheet.dart';
import 'package:money_wise/features/income/presentation/widgets/expected_income_sheet.dart';
import 'package:money_wise/features/income/presentation/widgets/savings_goal_sheet.dart';
import 'package:money_wise/features/labels/domain/label_service.dart';
import 'package:money_wise/generated/locale_keys.g.dart';
import 'package:money_wise/shared/domain/models/expense.dart';
import 'package:money_wise/shared/domain/models/income_entry.dart';
import 'package:money_wise/shared/domain/models/label.dart';
import 'package:rxdart/rxdart.dart';

part 'dashboard_store.g.dart';

/// Trend of the current month's savings, drives the Savings card's tint.
enum SavingsStatus { positive, negative, neutral }

@injectable
// ignore: library_private_types_in_public_api
class DashboardStore = _DashboardStore with _$DashboardStore;

abstract class _DashboardStore with Store {
  _DashboardStore(
    this._expenseService,
    this._getMonthlyIncome,
    this._setExpectedIncome,
    this._labelService,
    this._watchIncomeEntries,
    this._addIncomeEntry,
    this._removeIncomeEntry,
    this._setSavingsGoal,
    this._appNavigator,
  ) {
    _selectMonth(_selectedMonth);
    _labelSub = _labelService.labels$.listen(_onLabels);
  }

  final ExpenseService _expenseService;
  final GetMonthlyIncomeUseCase _getMonthlyIncome;
  final SetExpectedIncomeUseCase _setExpectedIncome;
  final LabelService _labelService;
  final WatchIncomeEntriesUseCase _watchIncomeEntries;
  final AddIncomeEntryUseCase _addIncomeEntry;
  final RemoveIncomeEntryUseCase _removeIncomeEntry;
  final SetSavingsGoalUseCase _setSavingsGoal;
  final AppNavigator _appNavigator;
  StreamSubscription<List<Expense>>? _expenseSub;
  StreamSubscription<List<IncomeEntry>>? _incomeEntriesSub;
  late final StreamSubscription<List<Label>> _labelSub;

  final PublishSubject<String> _errors = PublishSubject();
  Stream<String> get errors$ => _errors.stream;

  @readonly
  DateTime _selectedMonth =
      DateTime(DateTime.now().year, DateTime.now().month);

  @readonly
  ObservableList<Expense> _expenses = ObservableList();

  @readonly
  ObservableList<Label> _labels = ObservableList();

  @readonly
  ObservableList<IncomeEntry> _incomeEntries = ObservableList();

  @readonly
  int _expectedIncome = 0;

  @readonly
  int? _savingsGoal;

  @readonly
  int? _activeLabelId;

  /// Actual income entries and expenses can only be logged for the current
  /// month or the past — a future month hasn't happened yet. Expected income
  /// and the savings goal remain editable for any month (forward planning).
  @computed
  bool get isFutureMonth {
    final now = DateTime.now();
    return _selectedMonth.isAfter(DateTime(now.year, now.month));
  }

  @computed
  int get totalExpenses => _expenses.fold(0, (sum, e) => sum + e.amount);

  @computed
  int get actualIncome =>
      _incomeEntries.fold(0, (sum, e) => sum + e.amount);

  @computed
  bool get hasActualIncome => _incomeEntries.isNotEmpty;

  @computed
  bool get hasExpenses => _expenses.isNotEmpty;

  @computed
  int get savings => hasActualIncome
      ? actualIncome - totalExpenses
      : _expectedIncome - totalExpenses;

  @computed
  bool get savingsIsEstimated => !hasActualIncome;

  @computed
  SavingsStatus get savingsStatus {
    if (savings > 0) return SavingsStatus.positive;
    if (savings < 0) return SavingsStatus.negative;
    return SavingsStatus.neutral;
  }

  @computed
  int get savingsRatePct {
    final base = hasActualIncome ? actualIncome : _expectedIncome;
    if (base <= 0) return 0;
    return ((savings / base) * 100).round();
  }

  @computed
  double get goalProgress {
    final goal = _savingsGoal;
    if (goal == null || goal <= 0) return 0;
    return (savings / goal).clamp(0.0, 1.0);
  }

  /// Labels present in this month's expenses, ordered by descending spend.
  @computed
  List<Label> get filterLabels {
    final totals = <int, int>{};
    for (final e in _expenses) {
      totals[e.labelId] = (totals[e.labelId] ?? 0) + e.amount;
    }
    final present = _labels.where((l) => totals.containsKey(l.id)).toList()
      ..sort((a, b) => totals[b.id]!.compareTo(totals[a.id]!));
    return present;
  }

  @computed
  List<Expense> get recentExpenses {
    final filtered = _activeLabelId == null
        ? _expenses.toList()
        : _expenses.where((e) => e.labelId == _activeLabelId).toList();
    filtered.sort((a, b) => b.date.compareTo(a.date));
    return filtered.take(5).toList();
  }

  Label? labelFor(int id) {
    for (final label in _labels) {
      if (label.id == id) return label;
    }
    return null;
  }

  @action
  Future<void> _selectMonth(DateTime month) async {
    _selectedMonth = month;
    final income = await _getMonthlyIncome(month);
    _expectedIncome = income?.expectedIncome ?? 0;
    _savingsGoal = income?.savingsGoal;
    _expenseSub?.cancel();
    _expenseSub = _expenseService.watchByMonth(month).listen(_onExpenses);
    _incomeEntriesSub?.cancel();
    _incomeEntriesSub = _watchIncomeEntries(month).listen(_onIncomeEntries);
  }

  @action
  void _onExpenses(List<Expense> list) => _expenses = ObservableList.of(list);

  @action
  void _onLabels(List<Label> list) => _labels = ObservableList.of(list);

  @action
  void _onIncomeEntries(List<IncomeEntry> list) =>
      _incomeEntries = ObservableList.of(list);

  @action
  void prevMonth() => _selectMonth(
        DateTime(_selectedMonth.year, _selectedMonth.month - 1),
      );

  @action
  void nextMonth() => _selectMonth(
        DateTime(_selectedMonth.year, _selectedMonth.month + 1),
      );

  /// Jumps directly to a month, e.g. from [MonthPickerSheet].
  @action
  void selectMonth(int year, int monthIndex) =>
      _selectMonth(DateTime(year, monthIndex + 1));

  @action
  void selectLabel(int? labelId) =>
      _activeLabelId = _activeLabelId == labelId ? null : labelId;

  void onExpectedIncomeTap() => _appNavigator.showModal<void>(
        builder: (_) => ExpectedIncomeSheet(
          initialMonth: _selectedMonth,
          initialAmount: _expectedIncome,
          onSave: (month, amount) =>
              setExpectedIncome(month: month, amount: amount),
        ),
      );

  void onSavingsGoalTap() => _appNavigator.showModal<void>(
        builder: (_) => SavingsGoalSheet(
          initialAmount: _savingsGoal,
          onSave: setSavingsGoal,
        ),
      );

  void openAddIncomeEntry() => _appNavigator.showModal<void>(
        builder: (_) => AddIncomeEntrySheet(
          onSave: (source, amount) =>
              addIncomeEntry(source: source, amount: amount),
        ),
      );

  void openAddExpense() => _appNavigator.push(AddExpenseRoute());

  void openExpenseDetail(int id) =>
      _appNavigator.push(ExpenseDetailRoute(id: id));

  void seeAllExpenses() => _appNavigator.selectShellTab(1);

  @action
  Future<void> setExpectedIncome({
    required DateTime month,
    required int amount,
  }) async {
    final isCurrentMonth = month.year == _selectedMonth.year &&
        month.month == _selectedMonth.month;
    final previous = _expectedIncome;
    if (isCurrentMonth) _expectedIncome = amount;
    try {
      await _setExpectedIncome(month, amount);
    } catch (_) {
      if (isCurrentMonth) _expectedIncome = previous;
      _errors.add(LocaleKeys.errors_update_expected_income_failed);
    }
  }

  @action
  Future<void> setSavingsGoal(int amount) async {
    final previous = _savingsGoal;
    _savingsGoal = amount;
    try {
      await _setSavingsGoal(_selectedMonth, amount);
    } catch (_) {
      _savingsGoal = previous;
      _errors.add(LocaleKeys.errors_update_savings_goal_failed);
    }
  }

  Future<void> addIncomeEntry({
    required String source,
    required int amount,
  }) async {
    try {
      await _addIncomeEntry(_selectedMonth, source: source, amount: amount);
    } catch (_) {
      _errors.add(LocaleKeys.errors_add_income_entry_failed);
    }
  }

  @action
  Future<void> removeIncomeEntry(int id) async {
    final previous = ObservableList.of(_incomeEntries);
    _incomeEntries =
        ObservableList.of(_incomeEntries.where((e) => e.id != id));

    final approved = await _appNavigator.showUndoDeleteToast(
      LocaleKeys.income_entry_delete_pending,
    );
    if (!approved) {
      _incomeEntries = previous;
      return;
    }
    try {
      await _removeIncomeEntry(id);
    } catch (_) {
      _incomeEntries = previous;
      _errors.add(LocaleKeys.errors_remove_income_entry_failed);
    }
  }

  @action
  Future<void> deleteExpense(int id) async {
    final previous = ObservableList.of(_expenses);
    _expenses = ObservableList.of(_expenses.where((e) => e.id != id));

    final approved = await _appNavigator.showUndoDeleteToast(
      LocaleKeys.expenses_delete_pending,
    );
    if (!approved) {
      _expenses = previous;
      return;
    }
    try {
      await _expenseService.deleteExpense(id);
    } catch (_) {
      _expenses = previous;
      _errors.add(LocaleKeys.errors_delete_expense_failed);
    }
  }

  void dispose() {
    _expenseSub?.cancel();
    _incomeEntriesSub?.cancel();
    _labelSub.cancel();
    _errors.close();
  }
}
