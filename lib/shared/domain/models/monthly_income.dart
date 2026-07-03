import 'package:freezed_annotation/freezed_annotation.dart';

part 'monthly_income.freezed.dart';

@freezed
abstract class MonthlyIncome with _$MonthlyIncome {
  const factory MonthlyIncome({
    required int id,
    required int year,
    required int month,
    required int expectedIncome,
    int? savingsGoal,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _MonthlyIncome;
}
