import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:money_wise/shared/domain/models/expense.dart';
import 'package:money_wise/shared/domain/models/label.dart';
import 'package:money_wise/shared/widgets/expense_card.dart';
import 'package:money_wise_design_system/design_system.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';

/// [ExpenseCard] with swipe-to-delete. The whole row (card + red background)
/// is clipped to one shared [AppRadius.card] shape, so the delete background
/// always reads as one continuous rounded surface underneath the card —
/// never a mismatched corner or a gap around it.
class DismissibleExpenseCard extends HookWidget {
  const DismissibleExpenseCard({
    super.key,
    required this.expense,
    required this.label,
    required this.onDismissed,
    this.onTap,
  });

  final Expense expense;
  final Label? label;
  final ValueChanged<int> onDismissed;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: AppRadius.card,
      child: Dismissible(
        key: ValueKey(expense.id),
        direction: DismissDirection.endToStart,
        background: Container(
          alignment: Alignment.centerRight,
          padding: const EdgeInsets.only(right: AppSpacing.s20),
          child: const Icon(PhosphorIconsRegular.trash, color: AppColors.error),
        ),
        onDismissed: (_) => onDismissed(expense.id),
        child: ExpenseCard(expense: expense, label: label, onTap: onTap),
      ),
    );
  }
}
