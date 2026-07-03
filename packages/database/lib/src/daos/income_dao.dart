import 'package:drift/drift.dart';

import '../app_database.dart';
import '../models/income_entry_row.dart';
import '../tables/income_entries_table.dart';
import '../tables/monthly_income_table.dart';

part 'income_dao.g.dart';

/// Placeholder DAO — the Income feature is not implemented in the initial scaffold.
@DriftAccessor(tables: [MonthlyIncomeTable, IncomeEntriesTable])
class IncomeDao extends DatabaseAccessor<AppDatabase> with _$IncomeDaoMixin {
  IncomeDao(super.db);

  Stream<List<IncomeEntryRow>> watchEntries(int monthlyIncomeId) {
    return (select(incomeEntriesTable)
          ..where((t) => t.monthlyIncomeId.equals(monthlyIncomeId))
          ..orderBy([(t) => OrderingTerm.desc(t.date)]))
        .watch()
        .map((rows) => rows.map(IncomeEntryRow.fromRow).toList());
  }
}
