import 'package:drift/drift.dart';

import '../app_database.dart';
import '../models/expense_row.dart';
import '../tables/expenses_table.dart';
import '../tables/labels_table.dart';

part 'expenses_dao.g.dart';

@DriftAccessor(tables: [ExpensesTable, LabelsTable])
class ExpensesDao extends DatabaseAccessor<AppDatabase> with _$ExpensesDaoMixin {
  ExpensesDao(super.db);

  /// Live stream of expenses whose [ExpensesTable.date] falls within [month].
  Stream<List<ExpenseRow>> watchByMonth(DateTime month) {
    final start = DateTime(month.year, month.month);
    final end = DateTime(month.year, month.month + 1);
    return watchByRange(start, end);
  }

  /// Live stream of expenses whose [ExpensesTable.date] falls within
  /// `[start, end)` — used for arbitrary day/week/month range filtering.
  Stream<List<ExpenseRow>> watchByRange(DateTime start, DateTime end) {
    return (select(expensesTable)
          ..where((t) =>
              t.date.isBiggerOrEqualValue(start) &
              t.date.isSmallerThanValue(end))
          ..orderBy([(t) => OrderingTerm.desc(t.date)]))
        .watch()
        .map((rows) => rows.map(ExpenseRow.fromRow).toList());
  }

  Future<int> insertExpense({
    required int amount,
    required String description,
    required int labelId,
    required DateTime date,
    String? note,
  }) {
    return into(expensesTable).insert(
      ExpensesTableCompanion.insert(
        amount: amount,
        description: description,
        labelId: labelId,
        date: date,
        note: Value(note),
      ),
    );
  }

  Future<ExpenseRow?> getById(int id) async {
    final row = await (select(expensesTable)..where((t) => t.id.equals(id)))
        .getSingleOrNull();
    return row == null ? null : ExpenseRow.fromRow(row);
  }

  Future<int> updateExpense({
    required int id,
    required int amount,
    required String description,
    required int labelId,
    required DateTime date,
    String? note,
  }) {
    return (update(expensesTable)..where((t) => t.id.equals(id))).write(
      ExpensesTableCompanion(
        amount: Value(amount),
        description: Value(description),
        labelId: Value(labelId),
        date: Value(date),
        note: Value(note),
        updatedAt: Value(DateTime.now()),
      ),
    );
  }

  Future<int> deleteExpense(int id) =>
      (delete(expensesTable)..where((t) => t.id.equals(id))).go();
}
