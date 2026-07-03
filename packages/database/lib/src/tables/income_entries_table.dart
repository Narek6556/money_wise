import 'package:drift/drift.dart';

import 'monthly_income_table.dart';

/// An actual income receipt. Immutable once created — remove and re-add to change.
class IncomeEntriesTable extends Table {
  @override
  String get tableName => 'income_entries';

  IntColumn get id => integer().autoIncrement()();
  IntColumn get monthlyIncomeId =>
      integer().references(MonthlyIncomeTable, #id)();
  IntColumn get amount => integer()();
  TextColumn get source => text().nullable()();
  DateTimeColumn get date => dateTime()();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
}
