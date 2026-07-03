// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'labels_dao.dart';

// ignore_for_file: type=lint
mixin _$LabelsDaoMixin on DatabaseAccessor<AppDatabase> {
  $LabelsTableTable get labelsTable => attachedDatabase.labelsTable;
  LabelsDaoManager get managers => LabelsDaoManager(this);
}

class LabelsDaoManager {
  final _$LabelsDaoMixin _db;
  LabelsDaoManager(this._db);
  $$LabelsTableTableTableManager get labelsTable =>
      $$LabelsTableTableTableManager(_db.attachedDatabase, _db.labelsTable);
}
