import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import 'package:money_wise/features/dashboard/presentation/store/dashboard_store.dart';
import 'package:money_wise/shared/widgets/month_picker_sheet.dart';
import 'package:money_wise/shared/widgets/month_selector.dart';
import 'package:money_wise_design_system/design_system.dart';
import 'package:provider/provider.dart';

/// Wires the shared [MonthSelector] to [DashboardStore]'s selected month.
/// Tapping the label opens [MonthPickerSheet] to jump directly to a month.
class DashboardMonthSelector extends HookWidget {
  const DashboardMonthSelector({super.key});

  @override
  Widget build(BuildContext context) {
    final store = context.read<DashboardStore>();

    void openPicker() {
      showModalBottomSheet<void>(
        context: context,
        isScrollControlled: true,
        useSafeArea: true,
        backgroundColor: AppColors.surface,
        shape: const RoundedRectangleBorder(borderRadius: AppRadius.sheetBr),
        builder: (_) => MonthPickerSheet(
          selectedYear: store.selectedMonth.year,
          selectedMonthIndex: store.selectedMonth.month - 1,
          onSelect: store.selectMonth,
        ),
      );
    }

    return Observer(
      builder: (context) => MonthSelector(
        label: DateFormat.yMMMM(
          context.locale.languageCode,
        ).format(store.selectedMonth),
        onPrevious: store.prevMonth,
        onNext: store.nextMonth,
        onLabelTap: openPicker,
      ),
    );
  }
}
