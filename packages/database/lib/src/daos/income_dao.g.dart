// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'income_dao.dart';

// ignore_for_file: type=lint
mixin _$IncomeDaoMixin on DatabaseAccessor<AppDatabase> {
  $MonthlyIncomeTableTable get monthlyIncomeTable =>
      attachedDatabase.monthlyIncomeTable;
  $IncomeEntriesTableTable get incomeEntriesTable =>
      attachedDatabase.incomeEntriesTable;
  IncomeDaoManager get managers => IncomeDaoManager(this);
}

class IncomeDaoManager {
  final _$IncomeDaoMixin _db;
  IncomeDaoManager(this._db);
  $$MonthlyIncomeTableTableTableManager get monthlyIncomeTable =>
      $$MonthlyIncomeTableTableTableManager(
        _db.attachedDatabase,
        _db.monthlyIncomeTable,
      );
  $$IncomeEntriesTableTableTableManager get incomeEntriesTable =>
      $$IncomeEntriesTableTableTableManager(
        _db.attachedDatabase,
        _db.incomeEntriesTable,
      );
}
