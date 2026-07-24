import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import 'package:money_wise/features/dashboard/presentation/store/dashboard_store.dart';
import 'package:money_wise/generated/locale_keys.g.dart';
import 'package:money_wise/shared/domain/models/income_entry.dart';
import 'package:money_wise_design_system/design_system.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import 'package:provider/provider.dart';

/// Card listing this month's logged income entries and their total, with an
/// "add entry" affordance when the month is editable.
class ActualIncomeSection extends HookWidget {
  const ActualIncomeSection({super.key});

  @override
  Widget build(BuildContext context) {
    final store = context.read<DashboardStore>();
    return Observer(
      builder: (context) => Container(
        decoration: const BoxDecoration(
          color: AppColors.surface,
          borderRadius: AppRadius.card,
          border: Border.fromBorderSide(BorderSide(color: AppColors.border)),
          boxShadow: AppShadows.card,
        ),
        padding: AppSpacing.incomeCard,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Container(
              padding: const EdgeInsets.only(bottom: AppSpacing.s13),
              decoration: const BoxDecoration(
                border: Border(bottom: BorderSide(color: AppColors.border)),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.baseline,
                textBaseline: TextBaseline.alphabetic,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    LocaleKeys.dashboard_actual_income.tr().toUpperCase(),
                    style: AppTextStyles.eyebrow.copyWith(
                      color: AppColors.faint,
                    ),
                  ),
                  Text.rich(
                    TextSpan(
                      text: CurrencyFormatter.formatNumber(
                        store.actualIncome,
                      ),
                      style: AppTextStyles.amountInline.copyWith(
                        color: AppColors.fg,
                      ),
                      children: [
                        const WidgetSpan(child: SizedBox(width: 3)),
                        TextSpan(
                          text: 'AMD',
                          style: TextStyle(
                            fontSize:
                                AppTextStyles.amountInline.fontSize! * 0.62,
                            fontWeight: FontWeight.w600,
                            color: AppColors.muted,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            for (final entry in store.incomeEntries)
              _IncomeEntryRow(
                entry: entry,
                onRemove: () => store.removeIncomeEntry(entry.id),
              ),
            if (!store.isFutureMonth)
              GestureDetector(
                onTap: store.openAddIncomeEntry,
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    vertical: AppSpacing.s13,
                  ),
                  child: Row(
                    children: [
                      Container(
                        width: 22,
                        height: 22,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(7),
                          border: Border.all(
                            color: AppColors.accent,
                            width: 1.5,
                          ),
                        ),
                        child: const Icon(
                          PhosphorIconsBold.plus,
                          size: 12,
                          color: AppColors.accent,
                        ),
                      ),
                      const SizedBox(width: AppSpacing.s9),
                      Text(
                        LocaleKeys.dashboard_add_income_entry.tr(),
                        style: AppTextStyles.addIncomeLabel.copyWith(
                          color: AppColors.accent,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _IncomeEntryRow extends HookWidget {
  const _IncomeEntryRow({required this.entry, required this.onRemove});

  final IncomeEntry entry;
  final VoidCallback onRemove;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: AppSpacing.s13),
      decoration: const BoxDecoration(
        border: Border(bottom: BorderSide(color: AppColors.border)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            entry.source ?? '',
            style: AppTextStyles.incomeEntryName.copyWith(
              color: AppColors.fgSoft,
            ),
          ),
          Row(
            children: [
              Text(
                CurrencyFormatter.formatNumber(entry.amount),
                style: AppTextStyles.amountEntry.copyWith(color: AppColors.fg),
              ),
              const SizedBox(width: AppSpacing.s11),
              GestureDetector(
                onTap: onRemove,
                child: Container(
                  width: 28,
                  height: 28,
                  alignment: Alignment.center,
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    color: AppColors.surface,
                    border: Border.fromBorderSide(
                      BorderSide(color: AppColors.border2),
                    ),
                  ),
                  child: const Icon(
                    PhosphorIconsBold.minus,
                    size: 13,
                    color: AppColors.fgSoft,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
