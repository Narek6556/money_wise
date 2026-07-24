import 'package:easy_localization/easy_localization.dart';
import 'package:money_wise/generated/locale_keys.g.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:money_wise/shared/domain/models/expense.dart';
import 'package:money_wise/shared/domain/models/label.dart';
import 'package:money_wise_design_system/design_system.dart';

/// Single expense row used in the expense list and dashboard recents.
class ExpenseCard extends HookWidget {
  const ExpenseCard({
    super.key,
    required this.expense,
    this.label,
    this.onTap,
  });

  final Expense expense;
  final Label? label;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final color =
        label != null ? AppColors.fromHex(label!.color) : AppColors.muted;
    return Card(
      child: InkWell(
        onTap: onTap,
        borderRadius: AppRadius.card,
        child: Padding(
          padding: AppSpacing.cardPaddingMini,
          child: Row(
            children: [
              Container(
                width: 9,
                height: 38,
                decoration: BoxDecoration(
                  color: color,
                  borderRadius: BorderRadius.circular(5),
                ),
              ),
              const SizedBox(width: AppSpacing.s13),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(expense.description, style: AppTextStyles.expenseDesc),
                    const SizedBox(height: AppSpacing.s4),
                    Text(
                      '${label?.name ?? LocaleKeys.expenses_unlabeled.tr()} · '
                      '${DateFormatter.monthDay(context.locale.languageCode, expense.date)}',
                      style: AppTextStyles.expenseMeta
                          .copyWith(color: AppColors.muted),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: AppSpacing.s8),
              Text(
                CurrencyFormatter.format(expense.amount),
                style: AppTextStyles.amountExpense,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
