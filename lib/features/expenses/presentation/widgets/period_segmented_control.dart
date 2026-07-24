import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import 'package:money_wise/features/expenses/presentation/store/expense_store.dart';
import 'package:money_wise/generated/locale_keys.g.dart';
import 'package:money_wise_design_system/design_system.dart';
import 'package:provider/provider.dart';

/// Day / Week / Month three-way switch controlling [ExpenseStore.period].
class PeriodSegmentedControl extends HookWidget {
  const PeriodSegmentedControl({super.key});

  @override
  Widget build(BuildContext context) {
    final store = context.read<ExpenseStore>();
    final options = [
      (period: ExpensePeriod.day, label: LocaleKeys.expenses_period_day.tr()),
      (
        period: ExpensePeriod.week,
        label: LocaleKeys.expenses_period_week.tr(),
      ),
      (
        period: ExpensePeriod.month,
        label: LocaleKeys.expenses_period_month.tr(),
      ),
    ];

    return Observer(
      builder: (context) => Container(
        padding: const EdgeInsets.all(3),
        decoration: BoxDecoration(
          color: AppColors.surface,
          border: Border.all(color: AppColors.border),
          borderRadius: BorderRadius.circular(14),
        ),
        child: Row(
          children: [
            for (final option in options)
              Expanded(
                child: GestureDetector(
                  onTap: () => store.setPeriod(option.period),
                  child: AnimatedContainer(
                    duration: AppAnim.chipPress,
                    curve: AppAnim.ease,
                    height: 34,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: store.period == option.period
                          ? AppColors.fg
                          : Colors.transparent,
                      borderRadius: BorderRadius.circular(11),
                    ),
                    child: Text(
                      option.label,
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        color: store.period == option.period
                            ? Colors.white
                            : AppColors.muted,
                      ),
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
