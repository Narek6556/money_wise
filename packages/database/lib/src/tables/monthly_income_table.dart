import 'package:drift/drift.dart';

/// One row per YYYY-MM holding expected income and an optional savings goal.
class MonthlyIncomeTable extends Table {
  @override
  String get tableName => 'monthly_income';

  IntColumn get id => integer().autoIncrement()();
  IntColumn get year => integer()();
  IntColumn get month => integer()(); // 1-12
  IntColumn get expectedIncome => integer().withDefault(const Constant(0))();
  IntColumn get savingsGoal => integer().nullable()();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
  DateTimeColumn get updatedAt => dateTime().withDefault(currentDateAndTime)();
}
