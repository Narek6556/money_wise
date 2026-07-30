import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import 'package:money_wise/features/analytics/presentation/store/analytics_store.dart';
import 'package:money_wise/features/analytics/presentation/widgets/spending_donut_chart.dart';
import 'package:money_wise/generated/locale_keys.g.dart';
import 'package:money_wise_design_system/design_system.dart';
import 'package:provider/provider.dart';

/// Donut chart of this month's expenses by label, with a legend listing each
/// label's share.
class SpendingByCategoryCard extends HookWidget {
  const SpendingByCategoryCard({super.key});

  @override
  Widget build(BuildContext context) {
    final store = context.read<AnalyticsStore>();
    return Observer(
      builder: (context) {
        final segments = store.categoryBreakdown;
        return Container(
          padding: const EdgeInsets.fromLTRB(18, 18, 18, 20),
          decoration: const BoxDecoration(
            color: AppColors.surface,
            borderRadius: AppRadius.card,
            border: Border.fromBorderSide(BorderSide(color: AppColors.border)),
            boxShadow: AppShadows.card,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                LocaleKeys.analytics_spending_by_category.tr().toUpperCase(),
                style: AppTextStyles.eyebrow.copyWith(color: AppColors.faint),
              ),
              const SizedBox(height: AppSpacing.s16),
              if (segments.isEmpty)
                Text(
                  LocaleKeys.analytics_no_expenses.tr(),
                  style: AppTextStyles.expenseDesc.copyWith(
                    color: AppColors.muted,
                  ),
                )
              else
                Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    SpendingDonutChart(
                      segments: segments,
                      centerAmount: store.totalExpenses,
                    ),
                    const SizedBox(width: 22),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          for (final segment in segments) ...[
                            _LegendRow(segment: segment),
                            if (segment != segments.last)
                              const SizedBox(height: 10),
                          ],
                        ],
                      ),
                    ),
                  ],
                ),
            ],
          ),
        );
      },
    );
  }
}

class _LegendRow extends StatelessWidget {
  const _LegendRow({required this.segment});

  final CategoryBreakdown segment;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 9,
              height: 9,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: AppColors.fromHex(segment.label.color),
              ),
            ),
            const SizedBox(width: 8),
            Text(
              segment.label.name,
              style: const TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w500,
                color: AppColors.fgSoft,
              ),
            ),
          ],
        ),
        Text(
          '${(segment.pct * 100).round()}%',
          style: const TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w600,
            color: AppColors.fg,
          ),
        ),
      ],
    );
  }
}
