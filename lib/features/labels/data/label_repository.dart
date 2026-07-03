import 'package:injectable/injectable.dart';
import 'package:money_wise/shared/domain/models/label.dart';
import 'package:money_wise_database/money_wise_database.dart';

/// Maps [LabelRow] → [Label]. No business logic.
@lazySingleton
class LabelRepository {
  LabelRepository(this._db);

  final AppDatabase _db;

  LabelsDao get _dao => _db.labelsDao;

  Stream<List<Label>> watchAll() =>
      _dao.watchAll().map((rows) => rows.map(_toDomain).toList());

  Future<int> create({
    required String name,
    required String color,
    String? icon,
  }) =>
      _dao.insertLabel(name: name, color: color, icon: icon);

  Future<void> delete(int id) => _dao.deleteLabel(id);

  Label _toDomain(LabelRow row) => Label(
        id: row.id,
        name: row.name,
        color: row.color,
        icon: row.icon,
        createdAt: row.createdAt,
      );
}
