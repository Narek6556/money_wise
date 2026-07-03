import 'package:drift/drift.dart';

/// Global expense labels. Seeded with defaults on first launch.
class LabelsTable extends Table {
  @override
  String get tableName => 'labels';

  IntColumn get id => integer().autoIncrement()();
  TextColumn get name => text().withLength(min: 1, max: 50)();
  TextColumn get color => text()(); // hex string, e.g. #FF9500
  TextColumn get icon => text().nullable()();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
}
