import 'package:freezed_annotation/freezed_annotation.dart';

part 'income_entry.freezed.dart';

@freezed
abstract class IncomeEntry with _$IncomeEntry {
  const factory IncomeEntry({
    required int id,
    required int monthlyIncomeId,
    required int amount,
    String? source,
    required DateTime date,
    required DateTime createdAt,
  }) = _IncomeEntry;
}
