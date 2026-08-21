import 'dart:async';

import 'package:injectable/injectable.dart';
import 'package:mobx/mobx.dart';
import 'package:money_wise/features/expenses/domain/expense_service.dart';
import 'package:money_wise/features/income/domain/use_cases/get_monthly_income_use_case.dart';
import 'package:money_wise/features/income/domain/use_cases/watch_income_entries_use_case.dart';
import 'package:money_wise/features/labels/domain/label_service.dart';
import 'package:money_wise/shared/domain/models/expense.dart';
import 'package:money_wise/shared/domain/models/income_entry.dart';
import 'package:money_wise/shared/domain/models/label.dart';

part 'analytics_store.g.dart';

/// One label's share of the month's expenses.
class CategoryBreakdown {
  const CategoryBreakdown({
    required this.label,
    required this.amount,
    required this.pct,
  });

  final Label label;
  final int amount;

  /// 0..1
  final double pct;
}

/// A single month's savings (income − expenses), for the trend chart.
class MonthSavings {
  const MonthSavings({required this.month, required this.savings});

  final DateTime month;
  final int savings;
}

@injectable
// ignore: library_private_types_in_public_api
class AnalyticsStore = _AnalyticsStore with _$AnalyticsStore;

abstract class _AnalyticsStore with Store {
  _AnalyticsStore(
    this._expenseService,
    this._labelService,
    this._getMonthlyIncome,
    this._watchIncomeEntries,
  ) {
    _selectMonth(_selectedMonth);
    _labelSub = _labelService.labels$.listen(_onLabels);
  }

  final ExpenseService _expenseService;
  final LabelService _labelService;
  final GetMonthlyIncomeUseCase _getMonthlyIncome;
  final WatchIncomeEntriesUseCase _watchIncomeEntries;

  StreamSubscription<List<Expense>>? _expenseSub;
  StreamSubscription<List<IncomeEntry>>? _incomeEntriesSub;
  late final StreamSubscription<List<Label>> _labelSub;

  static const _trailingMonths = 5;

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
  ObservableList<MonthSavings> _savingsHistory = ObservableList();

  @computed
  bool get hasExpenses => _expenses.isNotEmpty;

  @computed
  int get totalExpenses => _expenses.fold(0, (sum, e) => sum + e.amount);

  @computed
  int get actualIncome =>
      _incomeEntries.fold(0, (sum, e) => sum + e.amount);

  @computed
  bool get hasActualIncome => _incomeEntries.isNotEmpty;

  /// Actual income if any has been logged this month, otherwise the expected
  /// income figure — same fallback convention as the Dashboard's savings.
  @computed
  int get displayIncome => hasActualIncome ? actualIncome : _expectedIncome;

  /// Labels present in this month's expenses with their share of the total,
  /// ordered by descending spend.
  @computed
  List<CategoryBreakdown> get categoryBreakdown {
    final totals = <int, int>{};
    for (final e in _expenses) {
      totals[e.labelId] = (totals[e.labelId] ?? 0) + e.amount;
    }
    final total = totalExpenses;
    final present = _labels.where((l) => totals.containsKey(l.id)).map((l) {
      final amount = totals[l.id]!;
      return CategoryBreakdown(
        label: l,
        amount: amount,
        pct: total > 0 ? amount / total : 0,
      );
    }).toList()
      ..sort((a, b) => b.amount.compareTo(a.amount));
    return present;
  }

  @action
  Future<void> _selectMonth(DateTime month) async {
    _selectedMonth = month;
    final income = await _getMonthlyIncome(month);
    _expectedIncome = income?.expectedIncome ?? 0;
    _expenseSub?.cancel();
    _expenseSub = _expenseService.watchByMonth(month).listen(_onExpenses);
    _incomeEntriesSub?.cancel();
    _incomeEntriesSub = _watchIncomeEntries(month).listen(_onIncomeEntries);
    unawaited(_loadSavingsHistory(month));
  }

  @action
  void _onExpenses(List<Expense> list) => _expenses = ObservableList.of(list);

  @action
  void _onLabels(List<Label> list) => _labels = ObservableList.of(list);

  @action
  void _onIncomeEntries(List<IncomeEntry> list) =>
      _incomeEntries = ObservableList.of(list);

  @action
  void prevMonth() =>
      _selectMonth(DateTime(_selectedMonth.year, _selectedMonth.month - 1));

  @action
  void nextMonth() =>
      _selectMonth(DateTime(_selectedMonth.year, _selectedMonth.month + 1));

  /// Jumps directly to a month, e.g. from the month strip picker.
  @action
  void selectMonth(int year, int monthIndex) =>
      _selectMonth(DateTime(year, monthIndex + 1));

  Future<int> _totalExpensesFor(DateTime month) async {
    final expenses = await _expenseService.watchByMonth(month).first;
    return expenses.fold<int>(0, (sum, e) => sum + e.amount);
  }

  Future<int> _incomeFor(DateTime month) async {
    final entries = await _watchIncomeEntries(month).first;
    final actual = entries.fold<int>(0, (sum, e) => sum + e.amount);
    if (actual > 0) return actual;
    final monthly = await _getMonthlyIncome(month);
    return monthly?.expectedIncome ?? 0;
  }

  @action
  Future<void> _loadSavingsHistory(DateTime anchorMonth) async {
    final months = [
      for (var i = _trailingMonths - 1; i >= 0; i--)
        DateTime(anchorMonth.year, anchorMonth.month - i),
    ];
    final results = <MonthSavings>[];
    for (final month in months) {
      final expenses = await _totalExpensesFor(month);
      final income = await _incomeFor(month);
      results.add(MonthSavings(month: month, savings: income - expenses));
    }
    // Discard if the user has since navigated to a different month.
    if (anchorMonth == _selectedMonth) {
      _savingsHistory = ObservableList.of(results);
    }
  }

  void dispose() {
    _expenseSub?.cancel();
    _incomeEntriesSub?.cancel();
    _labelSub.cancel();
  }
}
