import 'package:injectable/injectable.dart';
import 'package:money_wise/shared/domain/models/income_entry.dart';
import 'package:money_wise/shared/domain/models/monthly_income.dart';
import 'package:money_wise_database/money_wise_database.dart';

/// Maps [MonthlyIncomeRow]/[IncomeEntryRow] → domain models. No business logic.
@lazySingleton
class IncomeRepository {
  IncomeRepository(this._db);

  final AppDatabase _db;

  IncomeDao get _dao => _db.incomeDao;

  Future<MonthlyIncome?> getForMonth(DateTime month) async {
    final row = await _dao.getForMonth(month.year, month.month);
    return row == null ? null : _toDomain(row);
  }

  Future<void> setExpectedIncome(DateTime month, int amount) =>
      _dao.upsertExpectedIncome(month.year, month.month, amount);

  Future<void> setSavingsGoal(DateTime month, int amount) =>
      _dao.upsertSavingsGoal(month.year, month.month, amount);

  Stream<List<IncomeEntry>> watchEntries(DateTime month) {
    return _dao
        .watchEntriesForMonth(month.year, month.month)
        .map((rows) => rows.map(_entryToDomain).toList());
  }

  Future<void> addEntry(
    DateTime month, {
    required String source,
    required int amount,
  }) =>
      _dao.addEntry(
        year: month.year,
        month: month.month,
        amount: amount,
        source: source,
        date: DateTime.now(),
      );

  Future<void> removeEntry(int id) => _dao.deleteEntry(id);

  MonthlyIncome _toDomain(MonthlyIncomeRow row) => MonthlyIncome(
        id: row.id,
        year: row.year,
        month: row.month,
        expectedIncome: row.expectedIncome,
        savingsGoal: row.savingsGoal,
        createdAt: row.createdAt,
        updatedAt: row.updatedAt,
      );

  IncomeEntry _entryToDomain(IncomeEntryRow row) => IncomeEntry(
        id: row.id,
        monthlyIncomeId: row.monthlyIncomeId,
        amount: row.amount,
        source: row.source,
        date: row.date,
        createdAt: row.createdAt,
      );
}
