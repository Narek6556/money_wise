import 'package:freezed_annotation/freezed_annotation.dart';

import '../app_database.dart';

part 'income_entry_row.freezed.dart';

@freezed
abstract class IncomeEntryRow with _$IncomeEntryRow {
  const factory IncomeEntryRow({
    required int id,
    required int monthlyIncomeId,
    required int amount,
    String? source,
    required DateTime date,
    required DateTime createdAt,
  }) = _IncomeEntryRow;

  factory IncomeEntryRow.fromRow(IncomeEntriesTableData row) => IncomeEntryRow(
        id: row.id,
        monthlyIncomeId: row.monthlyIncomeId,
        amount: row.amount,
        source: row.source,
        date: row.date,
        createdAt: row.createdAt,
      );
}
