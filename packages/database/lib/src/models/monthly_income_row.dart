import 'package:freezed_annotation/freezed_annotation.dart';

import '../app_database.dart';

part 'monthly_income_row.freezed.dart';

@freezed
abstract class MonthlyIncomeRow with _$MonthlyIncomeRow {
  const factory MonthlyIncomeRow({
    required int id,
    required int year,
    required int month,
    required int expectedIncome,
    int? savingsGoal,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _MonthlyIncomeRow;

  factory MonthlyIncomeRow.fromRow(MonthlyIncomeTableData row) =>
      MonthlyIncomeRow(
        id: row.id,
        year: row.year,
        month: row.month,
        expectedIncome: row.expectedIncome,
        savingsGoal: row.savingsGoal,
        createdAt: row.createdAt,
        updatedAt: row.updatedAt,
      );
}
