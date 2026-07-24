import 'package:injectable/injectable.dart';
import 'package:money_wise/shared/domain/models/expense.dart';
import 'package:money_wise_database/money_wise_database.dart';

/// Maps [ExpenseRow] → [Expense]. No business logic.
@lazySingleton
class ExpenseRepository {
  ExpenseRepository(this._db);

  final AppDatabase _db;

  ExpensesDao get _dao => _db.expensesDao;

  Stream<List<Expense>> watchByMonth(DateTime month) =>
      _dao.watchByMonth(month).map((rows) => rows.map(_toDomain).toList());

  Stream<List<Expense>> watchByRange(DateTime start, DateTime end) => _dao
      .watchByRange(start, end)
      .map((rows) => rows.map(_toDomain).toList());

  Future<Expense?> getById(int id) async {
    final row = await _dao.getById(id);
    return row == null ? null : _toDomain(row);
  }

  Future<int> add({
    required int amount,
    required String description,
    required int labelId,
    required DateTime date,
    String? note,
  }) =>
      _dao.insertExpense(
        amount: amount,
        description: description,
        labelId: labelId,
        date: date,
        note: note,
      );

  Future<void> update({
    required int id,
    required int amount,
    required String description,
    required int labelId,
    required DateTime date,
    String? note,
  }) =>
      _dao.updateExpense(
        id: id,
        amount: amount,
        description: description,
        labelId: labelId,
        date: date,
        note: note,
      );

  Future<void> delete(int id) => _dao.deleteExpense(id);

  Expense _toDomain(ExpenseRow row) => Expense(
        id: row.id,
        amount: row.amount,
        description: row.description,
        labelId: row.labelId,
        date: row.date,
        note: row.note,
        createdAt: row.createdAt,
        updatedAt: row.updatedAt,
      );
}
