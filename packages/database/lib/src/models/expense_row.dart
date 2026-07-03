import 'package:freezed_annotation/freezed_annotation.dart';

import '../app_database.dart';

part 'expense_row.freezed.dart';

@freezed
abstract class ExpenseRow with _$ExpenseRow {
  const factory ExpenseRow({
    required int id,
    required int amount,
    required String description,
    required int labelId,
    required DateTime date,
    String? note,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _ExpenseRow;

  factory ExpenseRow.fromRow(ExpensesTableData row) => ExpenseRow(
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
