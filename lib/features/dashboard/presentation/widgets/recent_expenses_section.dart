import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import 'package:money_wise/features/dashboard/presentation/store/dashboard_store.dart';
import 'package:money_wise/generated/locale_keys.g.dart';
import 'package:money_wise/shared/widgets/dismissible_expense_card.dart';
import 'package:money_wise/shared/widgets/label_filter_row.dart';
import 'package:money_wise_design_system/design_system.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import 'package:provider/provider.dart';

/// Section header, label filter row, and recent-expenses list (or empty
/// state) for the current month. Each piece rebuilds independently.
class RecentExpensesSection extends HookWidget {
  const RecentExpensesSection({super.key});

  @override
  Widget build(BuildContext context) {
    final store = context.read<DashboardStore>();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Padding(
          padding: AppSpacing.pagePadding,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                LocaleKeys.dashboard_recent_expenses.tr(),
                style: AppTextStyles.sectionTitle.copyWith(
                  color: AppColors.fg,
                ),
              ),
              Observer(
                builder: (context) {
                  if (!store.hasExpenses) return const SizedBox.shrink();
                  return GestureDetector(
                    onTap: store.seeAllExpenses,
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Text(
                          LocaleKeys.dashboard_see_all.tr(),
                          style: AppTextStyles.seeAllLink.copyWith(
                            color: AppColors.muted,
                          ),
                        ),
                        const SizedBox(width: AppSpacing.s4),
                        const Icon(
                          PhosphorIconsRegular.arrowRight,
                          size: 14,
                          color: AppColors.muted,
                        ),
                      ],
                    ),
                  );
                },
              ),
            ],
          ),
        ),
        const SizedBox(height: AppSpacing.s14),
        Observer(
          builder: (context) {
            if (!store.hasExpenses) return const SizedBox.shrink();
            return Padding(
              padding: const EdgeInsets.only(bottom: AppSpacing.s16),
              child: LabelFilterRow(
                allLabel: LocaleKeys.dashboard_all_labels.tr(),
                labels: store.filterLabels,
                activeLabelId: store.activeLabelId,
                onSelect: store.selectLabel,
              ),
            );
          },
        ),
        Padding(
          padding: AppSpacing.pagePadding,
          child: Observer(
            builder: (context) {
              if (!store.hasExpenses) {
                final canAdd = !store.isFutureMonth;
                return EmptyState(
                  message: LocaleKeys.dashboard_no_expenses.tr(),
                  icon: PhosphorIconsRegular.receipt,
                  actionLabel: canAdd
                      ? LocaleKeys.expenses_add_expense.tr()
                      : null,
                  onAction: canAdd ? store.openAddExpense : null,
                );
              }
              final expenses = store.recentExpenses;
              return Column(
                children: [
                  for (var i = 0; i < expenses.length; i++) ...[
                    if (i > 0) const SizedBox(height: AppSpacing.s11),
                    DismissibleExpenseCard(
                      expense: expenses[i],
                      label: store.labelFor(expenses[i].labelId),
                      onDismissed: store.deleteExpense,
                      onTap: () => store.openExpenseDetail(expenses[i].id),
                    ),
                  ],
                ],
              );
            },
          ),
        ),
      ],
    );
  }
}
