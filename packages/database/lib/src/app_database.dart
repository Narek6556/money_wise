import 'dart:io';

import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

import 'daos/expenses_dao.dart';
import 'daos/income_dao.dart';
import 'daos/labels_dao.dart';
import 'tables/expenses_table.dart';
import 'tables/income_entries_table.dart';
import 'tables/labels_table.dart';
import 'tables/monthly_income_table.dart';

part 'app_database.g.dart';

@DriftDatabase(
  tables: [LabelsTable, ExpensesTable, MonthlyIncomeTable, IncomeEntriesTable],
  daos: [LabelsDao, ExpensesDao, IncomeDao],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(_openConnection());

  /// In-memory / custom executor constructor for tests.
  AppDatabase.forTesting(super.executor);

  @override
  int get schemaVersion => 1;

  @override
  MigrationStrategy get migration => MigrationStrategy(
        onCreate: (m) async {
          await m.createAll();
          await _seedDefaultLabels();
        },
        onUpgrade: (m, from, to) async {
          // Migrations go here when schemaVersion increases.
        },
      );

  Future<void> _seedDefaultLabels() async {
    const defaults = <(String, String, String)>[
      ('Food', '#FF9500', 'fork.knife'),
      ('Transport', '#007AFF', 'car.fill'),
      ('Rent', '#5856D6', 'house.fill'),
      ('Mortgage', '#5856D6', 'house.circle.fill'),
      ('Entertainment', '#FF2D55', 'star.fill'),
      ('Health', '#34C759', 'heart.fill'),
      ('Subscriptions', '#FF9F0A', 'repeat'),
      ('Shopping', '#30B0C7', 'bag.fill'),
      ('Gifts', '#BF5AF2', 'gift.fill'),
      ('Education', '#32ADE6', 'book.fill'),
      ('Other', '#8E8E93', 'ellipsis.circle.fill'),
    ];
    for (final (name, color, icon) in defaults) {
      await into(labelsTable).insert(
        LabelsTableCompanion.insert(name: name, color: color, icon: Value(icon)),
      );
    }
  }
}

LazyDatabase _openConnection() {
  return LazyDatabase(() async {
    final dir = await getApplicationDocumentsDirectory();
    final file = File(p.join(dir.path, 'money_wise.sqlite'));
    return NativeDatabase.createInBackground(file);
  });
}
