import 'dart:async';

import 'package:injectable/injectable.dart';
import 'package:mobx/mobx.dart';
import 'package:money_wise/features/expenses/domain/expense_service.dart';
import 'package:money_wise/features/income/domain/income_service.dart';
import 'package:money_wise/shared/domain/models/expense.dart';

part 'dashboard_store.g.dart';

const List<String> _monthNames = [
  'January', 'February', 'March', 'April', 'May', 'June',
  'July', 'August', 'September', 'October', 'November', 'December',
];

@injectable
// ignore: library_private_types_in_public_api
class DashboardStore = _DashboardStore with _$DashboardStore;

abstract class _DashboardStore with Store {
  _DashboardStore(this._expenseService, this._incomeService) {
    _selectMonth(_selectedMonth);
  }

  final ExpenseService _expenseService;
  final IncomeService _incomeService;
  StreamSubscription<List<Expense>>? _expenseSub;

  @readonly
  DateTime _selectedMonth =
      DateTime(DateTime.now().year, DateTime.now().month);

  @readonly
  int _totalExpenses = 0;

  @readonly
  int _expectedIncome = 0;

  @computed
  String get monthLabel =>
      '${_monthNames[_selectedMonth.month - 1]} ${_selectedMonth.year}';

  @computed
  bool get canGoNext {
    final now = DateTime.now();
    return _selectedMonth.isBefore(DateTime(now.year, now.month));
  }

  @action
  void _selectMonth(DateTime month) {
    _selectedMonth = month;
    _expectedIncome = _incomeService.monthlyIncomeFor(month).expectedIncome;
    _expenseSub?.cancel();
    _expenseSub = _expenseService.watchByMonth(month).listen(_onExpenses);
  }

  @action
  void _onExpenses(List<Expense> list) =>
      _totalExpenses = list.fold(0, (sum, e) => sum + e.amount);

  @action
  void prevMonth() => _selectMonth(
        DateTime(_selectedMonth.year, _selectedMonth.month - 1),
      );

  @action
  void nextMonth() {
    if (!canGoNext) return;
    _selectMonth(DateTime(_selectedMonth.year, _selectedMonth.month + 1));
  }

  void dispose() => _expenseSub?.cancel();
}
