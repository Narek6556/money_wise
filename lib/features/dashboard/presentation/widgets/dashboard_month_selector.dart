import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import 'package:money_wise/features/dashboard/presentation/store/dashboard_store.dart';
import 'package:money_wise/shared/widgets/month_strip_picker.dart';
import 'package:provider/provider.dart';

/// Wires the shared [MonthStripPicker] to [DashboardStore]'s selected month.
class DashboardMonthSelector extends HookWidget {
  const DashboardMonthSelector({super.key});

  @override
  Widget build(BuildContext context) {
    final store = context.read<DashboardStore>();
    return Observer(
      builder: (context) => MonthStripPicker(
        selectedMonth: store.selectedMonth,
        onMonthSelected: (month) =>
            store.selectMonth(month.year, month.month - 1),
      ),
    );
  }
}
