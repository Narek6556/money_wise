import 'package:freezed_annotation/freezed_annotation.dart';

part 'nav_event.freezed.dart';

/// One-shot navigation intents emitted by stores and handled by pages.
@freezed
sealed class NavEvent with _$NavEvent {
  const factory NavEvent.pop() = NavPop;
  const factory NavEvent.openExpenseDetail(int id) = NavOpenExpenseDetail;
  const factory NavEvent.openAddExpense() = NavOpenAddExpense;
  const factory NavEvent.openMonthlyIncome(int year, int month) =
      NavOpenMonthlyIncome;
  const factory NavEvent.openExpectedIncomeSheet() = NavOpenExpectedIncomeSheet;
  const factory NavEvent.openAddIncomeEntrySheet() = NavOpenAddIncomeEntrySheet;
  const factory NavEvent.openExpenseList() = NavOpenExpenseList;
  const factory NavEvent.openSavingsGoalSheet() = NavOpenSavingsGoalSheet;
}
