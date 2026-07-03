import 'package:drift/drift.dart';

import '../app_database.dart';
import '../models/label_row.dart';
import '../tables/labels_table.dart';

part 'labels_dao.g.dart';

@DriftAccessor(tables: [LabelsTable])
class LabelsDao extends DatabaseAccessor<AppDatabase> with _$LabelsDaoMixin {
  LabelsDao(super.db);

  Stream<List<LabelRow>> watchAll() {
    return (select(labelsTable)..orderBy([(t) => OrderingTerm.asc(t.name)]))
        .watch()
        .map((rows) => rows.map(LabelRow.fromRow).toList());
  }

  Future<int> insertLabel({
    required String name,
    required String color,
    String? icon,
  }) {
    return into(labelsTable).insert(
      LabelsTableCompanion.insert(name: name, color: color, icon: Value(icon)),
    );
  }

  Future<bool> updateLabel({
    required int id,
    required String name,
    required String color,
    String? icon,
  }) {
    return update(labelsTable).replace(
      LabelsTableCompanion(
        id: Value(id),
        name: Value(name),
        color: Value(color),
        icon: Value(icon),
      ),
    );
  }

  Future<int> deleteLabel(int id) =>
      (delete(labelsTable)..where((t) => t.id.equals(id))).go();
}
