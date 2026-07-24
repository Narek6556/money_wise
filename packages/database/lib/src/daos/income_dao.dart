import 'package:drift/drift.dart';

import '../app_database.dart';
import '../models/income_entry_row.dart';
import '../models/monthly_income_row.dart';
import '../tables/income_entries_table.dart';
import '../tables/monthly_income_table.dart';

part 'income_dao.g.dart';

@DriftAccessor(tables: [MonthlyIncomeTable, IncomeEntriesTable])
class IncomeDao extends DatabaseAccessor<AppDatabase> with _$IncomeDaoMixin {
  IncomeDao(super.db);

  Stream<List<IncomeEntryRow>> watchEntriesForMonth(int year, int month) {
    final query = select(incomeEntriesTable).join([
      innerJoin(
        monthlyIncomeTable,
        monthlyIncomeTable.id.equalsExp(incomeEntriesTable.monthlyIncomeId),
      ),
    ])
      ..where(
        monthlyIncomeTable.year.equals(year) &
            monthlyIncomeTable.month.equals(month),
      )
      ..orderBy([OrderingTerm.desc(incomeEntriesTable.date)]);
    return query.watch().map(
          (rows) => rows
              .map((row) => IncomeEntryRow.fromRow(row.readTable(incomeEntriesTable)))
              .toList(),
        );
  }

  Future<MonthlyIncomeRow?> getForMonth(int year, int month) async {
    final row = await (select(monthlyIncomeTable)
          ..where((t) => t.year.equals(year) & t.month.equals(month)))
        .getSingleOrNull();
    return row == null ? null : MonthlyIncomeRow.fromRow(row);
  }

  Future<void> upsertExpectedIncome(
    int year,
    int month,
    int expectedIncome,
  ) async {
    final id = await _getOrCreateMonthlyIncomeId(year, month);
    await (update(monthlyIncomeTable)..where((t) => t.id.equals(id))).write(
      MonthlyIncomeTableCompanion(
        expectedIncome: Value(expectedIncome),
        updatedAt: Value(DateTime.now()),
      ),
    );
  }

  Future<void> upsertSavingsGoal(
    int year,
    int month,
    int savingsGoal,
  ) async {
    final id = await _getOrCreateMonthlyIncomeId(year, month);
    await (update(monthlyIncomeTable)..where((t) => t.id.equals(id))).write(
      MonthlyIncomeTableCompanion(
        savingsGoal: Value(savingsGoal),
        updatedAt: Value(DateTime.now()),
      ),
    );
  }

  Future<int> addEntry({
    required int year,
    required int month,
    required int amount,
    String? source,
    required DateTime date,
  }) async {
    final monthlyIncomeId = await _getOrCreateMonthlyIncomeId(year, month);
    return into(incomeEntriesTable).insert(
      IncomeEntriesTableCompanion.insert(
        monthlyIncomeId: monthlyIncomeId,
        amount: amount,
        source: Value(source),
        date: date,
      ),
    );
  }

  Future<void> deleteEntry(int id) =>
      (delete(incomeEntriesTable)..where((t) => t.id.equals(id))).go();

  Future<int> _getOrCreateMonthlyIncomeId(int year, int month) async {
    final existing = await (select(monthlyIncomeTable)
          ..where((t) => t.year.equals(year) & t.month.equals(month)))
        .getSingleOrNull();
    if (existing != null) return existing.id;
    return into(monthlyIncomeTable).insert(
      MonthlyIncomeTableCompanion.insert(year: year, month: month),
    );
  }
}
