import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import 'package:money_wise/features/analytics/presentation/store/analytics_store.dart';
import 'package:money_wise/generated/locale_keys.g.dart';
import 'package:money_wise_design_system/design_system.dart';
import 'package:provider/provider.dart';

/// Income / Expenses totals for the month — read-only [MiniSummaryCard]s
/// (no `onTap`), unlike the Dashboard's editable Expected Income card.
class AnalyticsSummaryRow extends HookWidget {
  const AnalyticsSummaryRow({super.key});

  @override
  Widget build(BuildContext context) {
    final store = context.read<AnalyticsStore>();
    return Observer(
      builder: (context) => Row(
        children: [
          Expanded(
            child: MiniSummaryCard(
              eyebrow: LocaleKeys.analytics_income.tr(),
              amount: store.displayIncome,
            ),
          ),
          const SizedBox(width: AppSpacing.s11),
          Expanded(
            child: MiniSummaryCard(
              eyebrow: LocaleKeys.analytics_expenses.tr(),
              amount: store.totalExpenses,
            ),
          ),
        ],
      ),
    );
  }
}
