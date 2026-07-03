// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'expenses_dao.dart';

// ignore_for_file: type=lint
mixin _$ExpensesDaoMixin on DatabaseAccessor<AppDatabase> {
  $LabelsTableTable get labelsTable => attachedDatabase.labelsTable;
  $ExpensesTableTable get expensesTable => attachedDatabase.expensesTable;
  ExpensesDaoManager get managers => ExpensesDaoManager(this);
}

class ExpensesDaoManager {
  final _$ExpensesDaoMixin _db;
  ExpensesDaoManager(this._db);
  $$LabelsTableTableTableManager get labelsTable =>
      $$LabelsTableTableTableManager(_db.attachedDatabase, _db.labelsTable);
  $$ExpensesTableTableTableManager get expensesTable =>
      $$ExpensesTableTableTableManager(_db.attachedDatabase, _db.expensesTable);
}
