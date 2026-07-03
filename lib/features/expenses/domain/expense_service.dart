import 'dart:async';

import 'package:injectable/injectable.dart';
import 'package:money_wise/features/expenses/data/expense_repository.dart';
import 'package:money_wise/shared/domain/models/expense.dart';
import 'package:money_wise/shared/services/event_bus.dart';
import 'package:rxdart/rxdart.dart';

/// Exposes the current month's expenses and the mutation operations.
@singleton
class ExpenseService {
  ExpenseService(this._repo, this._eventBus) {
    _bind(DateTime.now());
  }

  final ExpenseRepository _repo;
  final EventBus _eventBus;

  final BehaviorSubject<List<Expense>> _expenses = BehaviorSubject.seeded([]);
  StreamSubscription<List<Expense>>? _sub;

  Stream<List<Expense>> get expenses$ => _expenses.stream;

  /// Live expenses for an arbitrary [month] (used by month-scoped screens like
  /// Home). Independent of the current-month [expenses$] subject.
  Stream<List<Expense>> watchByMonth(DateTime month) =>
      _repo.watchByMonth(month);

  void _bind(DateTime month) {
    _sub?.cancel();
    _sub = _repo.watchByMonth(month).listen(_expenses.add);
  }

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

  Future<void> deleteExpense(int id) async {
    await _repo.delete(id);
    _eventBus.emit(AppEvent.expenseDeleted(id));
  }
}
