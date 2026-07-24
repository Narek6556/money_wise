import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import 'package:money_wise/features/expenses/presentation/store/expense_store.dart';
import 'package:money_wise/features/expenses/presentation/widgets/calendar_picker_sheet.dart';
import 'package:money_wise/features/expenses/presentation/widgets/period_format.dart';
import 'package:money_wise/shared/widgets/chevron_button.dart';
import 'package:money_wise/shared/widgets/month_picker_sheet.dart';
import 'package:money_wise_design_system/design_system.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import 'package:provider/provider.dart';

/// Prev/next arrows around a tappable range label ("‹ July 2026 ›"). Tapping
/// the label opens the month-grid or day-calendar picker, whichever matches
/// the store's current period.
class PeriodNavigator extends HookWidget {
  const PeriodNavigator({super.key});

  @override
  Widget build(BuildContext context) {
    final store = context.read<ExpenseStore>();

    void openPicker() {
      switch (store.period) {
        case ExpensePeriod.month:
          showModalBottomSheet<void>(
            context: context,
            isScrollControlled: true,
            useSafeArea: true,
            backgroundColor: AppColors.surface,
            shape: const RoundedRectangleBorder(
              borderRadius: AppRadius.sheetBr,
            ),
            builder: (_) => MonthPickerSheet(
              selectedYear: store.selectedMonth.year,
              selectedMonthIndex: store.selectedMonth.month - 1,
              onSelect: store.jumpToMonth,
            ),
          );
        case ExpensePeriod.day:
          showModalBottomSheet<void>(
            context: context,
            isScrollControlled: true,
            useSafeArea: true,
            backgroundColor: AppColors.surface,
            shape: const RoundedRectangleBorder(
              borderRadius: AppRadius.sheetBr,
            ),
            builder: (_) => CalendarPickerSheet(
              initialYear: store.selectedDay.year,
              initialMonthIndex: store.selectedDay.month - 1,
              isHighlighted: (day) =>
                  day.year == store.selectedDay.year &&
                  day.month == store.selectedDay.month &&
                  day.day == store.selectedDay.day,
              onSelectDay: store.jumpToDay,
            ),
          );
        case ExpensePeriod.week:
          final weekEnd =
              store.selectedWeekStart.add(const Duration(days: 6));
          showModalBottomSheet<void>(
            context: context,
            isScrollControlled: true,
            useSafeArea: true,
            backgroundColor: AppColors.surface,
            shape: const RoundedRectangleBorder(
              borderRadius: AppRadius.sheetBr,
            ),
            builder: (_) => CalendarPickerSheet(
              initialYear: store.selectedWeekStart.year,
              initialMonthIndex: store.selectedWeekStart.month - 1,
              isHighlighted: (day) =>
                  !day.isBefore(store.selectedWeekStart) &&
                  !day.isAfter(weekEnd),
              onSelectDay: store.jumpToWeek,
            ),
          );
      }
    }

    return Observer(
      builder: (context) => Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          ChevronButton(
            icon: PhosphorIconsRegular.caretLeft,
            onTap: store.previous,
          ),
          const SizedBox(width: 14),
          GestureDetector(
            onTap: openPicker,
            child: Text(
              periodRangeLabel(context, store),
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                letterSpacing: -0.16,
                color: AppColors.fg,
              ),
            ),
          ),
          const SizedBox(width: 14),
          ChevronButton(
            icon: PhosphorIconsRegular.caretRight,
            onTap: store.next,
          ),
        ],
      ),
    );
  }
}
