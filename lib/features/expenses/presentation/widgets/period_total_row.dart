import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import 'package:money_wise/features/expenses/presentation/store/expense_store.dart';
import 'package:money_wise/features/expenses/presentation/widgets/period_format.dart';
import 'package:money_wise_design_system/design_system.dart';
import 'package:provider/provider.dart';

/// Uppercase range label + total for the currently filtered period, above
/// the expense list. Hidden when the period has no expenses.
class PeriodTotalRow extends HookWidget {
  const PeriodTotalRow({super.key});

  @override
  Widget build(BuildContext context) {
    final store = context.read<ExpenseStore>();
    return Observer(
      builder: (context) {
        if (!store.hasExpenses) return const SizedBox.shrink();
        return Container(
          padding: const EdgeInsets.fromLTRB(2, 10, 2, 12),
          decoration: const BoxDecoration(
            border: Border(bottom: BorderSide(color: AppColors.border)),
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.baseline,
            textBaseline: TextBaseline.alphabetic,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                periodRangeLabel(context, store).toUpperCase(),
                style: AppTextStyles.eyebrow.copyWith(color: AppColors.faint),
              ),
              Text.rich(
                TextSpan(
                  text: CurrencyFormatter.formatNumber(store.periodTotal),
                  style: const TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.w600,
                    letterSpacing: -0.34,
                    color: AppColors.fg,
                    fontFeatures: [FontFeature.tabularFigures()],
                  ),
                  children: [
                    const WidgetSpan(child: SizedBox(width: 3)),
                    const TextSpan(
                      text: 'AMD',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: AppColors.muted,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
