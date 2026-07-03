import 'package:injectable/injectable.dart';
import 'package:money_wise/shared/domain/models/monthly_income.dart';

/// Placeholder. Will manage `MonthlyIncome` and its `IncomeEntry` records.
@singleton
class IncomeService {
  IncomeService();

  /// Mock domain source for the selected month's income.
  // TODO: replace with a Drift-backed read when the Income feature lands.
  MonthlyIncome monthlyIncomeFor(DateTime month) {
    final now = DateTime.now();
    return MonthlyIncome(
      id: 0,
      year: month.year,
      month: month.month,
      expectedIncome: 700000,
      savingsGoal: 300000,
      createdAt: now,
      updatedAt: now,
    );
  }
}
