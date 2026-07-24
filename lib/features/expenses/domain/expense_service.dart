import 'package:injectable/injectable.dart';
import 'package:money_wise/features/expenses/data/expense_repository.dart';
import 'package:money_wise/shared/domain/models/expense.dart';
import 'package:money_wise/shared/services/event_bus.dart';

/// Exposes expense queries and the mutation operations.
@singleton
class ExpenseService {
  ExpenseService(this._repo, this._eventBus);

  final ExpenseRepository _repo;
  final EventBus _eventBus;

  /// Live expenses for an arbitrary [month] (used by month-scoped screens like
  /// Home).
  Stream<List<Expense>> watchByMonth(DateTime month) =>
      _repo.watchByMonth(month);

  /// Live expenses within `[start, end)` — used for day/week/arbitrary range
  /// filtering (e.g. the Expenses list's period picker).
  Stream<List<Expense>> watchByRange(DateTime start, DateTime end) =>
      _repo.watchByRange(start, end);

  /// One-off fetch by id — used by the detail screen, which may be reached
  /// for an expense outside the current month.
  Future<Expense?> getExpense(int id) => _repo.getById(id);

  Future<void> addExpense({
    required int amount,
    required String description,
    required int labelId,
    required DateTime date,
    String? note,
  }) async {
    final id = await _repo.add(
      amount: amount,
      description: description,
      labelId: labelId,
      date: date,
      note: note,
    );
    final now = DateTime.now();
    _eventBus.emit(
      AppEvent.expenseAdded(
        Expense(
          id: id,
          amount: amount,
          description: description,
          labelId: labelId,
          date: date,
          note: note,
          createdAt: now,
          updatedAt: now,
        ),
      ),
    );
  }

  Future<void> updateExpense({
    required int id,
    required int amount,
    required String description,
    required int labelId,
    required DateTime date,
    String? note,
  }) async {
    await _repo.update(
      id: id,
      amount: amount,
      description: description,
      labelId: labelId,
      date: date,
      note: note,
    );
    final updated = await _repo.getById(id);
    if (updated != null) _eventBus.emit(AppEvent.expenseUpdated(updated));
  }

  Future<void> deleteExpense(int id) async {
    await _repo.delete(id);
    _eventBus.emit(AppEvent.expenseDeleted(id));
  }
}
