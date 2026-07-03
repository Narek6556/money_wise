import 'package:drift/drift.dart';

import 'labels_table.dart';

/// A single expense record. `labelId` references [LabelsTable].
class ExpensesTable extends Table {
  @override
  String get tableName => 'expenses';

  IntColumn get id => integer().autoIncrement()();
  IntColumn get amount => integer()(); // AMD, no decimals
  TextColumn get description => text().withLength(min: 1, max: 200)();
  IntColumn get labelId => integer().references(LabelsTable, #id)();
  DateTimeColumn get date => dateTime()(); // the day the expense occurred
  TextColumn get note => text().nullable()();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
  DateTimeColumn get updatedAt => dateTime().withDefault(currentDateAndTime)();
}
