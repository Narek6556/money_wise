import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import 'package:money_wise/features/expenses/presentation/store/expense_store.dart';
import 'package:money_wise/generated/locale_keys.g.dart';
import 'package:money_wise/shared/widgets/dismissible_expense_card.dart';
import 'package:money_wise_design_system/design_system.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import 'package:provider/provider.dart';

/// The current period's expenses, grouped by day — or a centered, static
/// empty state when there's nothing to show. Returns sliver content directly
/// so it composes into the page's own `CustomScrollView`.
class ExpensesList extends HookWidget {
  const ExpensesList({super.key});

  @override
  Widget build(BuildContext context) {
    final store = context.read<ExpenseStore>();
    return Observer(
      builder: (context) {
        if (!store.hasExpenses) {
          return SliverFillRemaining(
            hasScrollBody: false,
            child: Center(
              child: EmptyState(
                message: LocaleKeys.expenses_empty.tr(),
                icon: PhosphorIconsRegular.receipt,
                actionLabel: LocaleKeys.expenses_add_expense.tr(),
                onAction: store.openAddExpense,
              ),
            ),
          );
        }

        final groups = store.groupedExpenses;
        final locale = context.locale.languageCode;

        return SliverPadding(
          padding: const EdgeInsets.fromLTRB(
            AppSpacing.s18,
            AppSpacing.s4,
            AppSpacing.s18,
            100,
          ),
          sliver: SliverList(
            delegate: SliverChildBuilderDelegate(
              (context, index) {
                final group = groups[index];
                return Padding(
                  padding:
                      EdgeInsets.only(top: index == 0 ? 0 : AppSpacing.s16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(
                          bottom: AppSpacing.s8,
                          left: 2,
                          right: 2,
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              DateFormat.MMMd(locale).format(group.date),
                              style: const TextStyle(
                                fontSize: 12.5,
                                fontWeight: FontWeight.w600,
                                color: AppColors.muted,
                              ),
                            ),
                            if (store.period != ExpensePeriod.day)
                              Text.rich(
                                TextSpan(
                                  text: CurrencyFormatter.formatNumber(
                                    group.total,
                                  ),
                                  style: const TextStyle(
                                    fontSize: 12.5,
                                    fontWeight: FontWeight.w600,
                                    color: AppColors.muted,
                                    fontFeatures: [
                                      FontFeature.tabularFigures(),
                                    ],
                                  ),
                                  children: [
                                    const WidgetSpan(
                                      child: SizedBox(width: 2),
                                    ),
                                    const TextSpan(
                                      text: 'AMD',
                                      style: TextStyle(
                                        fontSize: 10.5,
                                        fontWeight: FontWeight.w600,
                                        color: AppColors.faint,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                          ],
                        ),
                      ),
                      for (var i = 0; i < group.expenses.length; i++) ...[
                        if (i > 0) const SizedBox(height: AppSpacing.s11),
                        DismissibleExpenseCard(
                          expense: group.expenses[i],
                          label: store.labelFor(group.expenses[i].labelId),
                          onDismissed: store.deleteExpense,
                          onTap: () =>
                              store.openExpenseDetail(group.expenses[i].id),
                        ),
                      ],
                    ],
                  ),
                );
              },
              childCount: groups.length,
            ),
          ),
        );
      },
    );
  }
}
