import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/widgets.dart';
import 'package:money_wise/features/expenses/presentation/store/expense_store.dart';

/// Human-readable label for the store's currently selected period — shared
/// by [PeriodNavigator] (nav header) and [PeriodTotalRow] (totals row) so
/// both always agree.
String periodRangeLabel(BuildContext context, ExpenseStore store) {
  final locale = context.locale.languageCode;
  switch (store.period) {
    case ExpensePeriod.day:
      return DateFormat.yMMMMd(locale).format(store.selectedDay);
    case ExpensePeriod.week:
      final end = store.selectedWeekStart.add(const Duration(days: 6));
      return '${DateFormat.MMMd(locale).format(store.selectedWeekStart)} '
          '– ${DateFormat.MMMd(locale).format(end)}';
    case ExpensePeriod.month:
      return DateFormat.yMMMM(locale).format(store.selectedMonth);
  }
}
