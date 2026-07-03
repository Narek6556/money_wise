import 'package:freezed_annotation/freezed_annotation.dart';

import '../app_database.dart';

part 'label_row.freezed.dart';

@freezed
abstract class LabelRow with _$LabelRow {
  const factory LabelRow({
    required int id,
    required String name,
    required String color,
    String? icon,
    required DateTime createdAt,
  }) = _LabelRow;

  factory LabelRow.fromRow(LabelsTableData row) => LabelRow(
        id: row.id,
        name: row.name,
        color: row.color,
        icon: row.icon,
        createdAt: row.createdAt,
      );
}
