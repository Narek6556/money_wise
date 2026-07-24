import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import 'package:money_wise/features/dashboard/presentation/store/dashboard_store.dart';
import 'package:money_wise/generated/locale_keys.g.dart';
import 'package:money_wise_design_system/design_system.dart';
import 'package:provider/provider.dart';

/// Mini summary card showing the month's total expenses.
class TotalExpensesCard extends HookWidget {
  const TotalExpensesCard({super.key});

  @override
  Widget build(BuildContext context) {
    final store = context.read<DashboardStore>();
    return Observer(
      builder: (context) => MiniSummaryCard(
        eyebrow: LocaleKeys.dashboard_total_expenses.tr(),
        amount: store.totalExpenses,
      ),
    );
  }
}
