import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import 'package:money_wise/features/analytics/presentation/store/analytics_store.dart';
import 'package:money_wise/generated/locale_keys.g.dart';
import 'package:money_wise_design_system/design_system.dart';
import 'package:provider/provider.dart';

/// This month's labels ranked by spend, each with a proportional bar —
/// read-only, no tap targets.
class TopCategoriesCard extends HookWidget {
  const TopCategoriesCard({super.key});

  @override
  Widget build(BuildContext context) {
    final store = context.read<AnalyticsStore>();
    return Observer(
      builder: (context) {
        final segments = store.categoryBreakdown;
        if (segments.isEmpty) return const SizedBox.shrink();
        return Container(
          padding: const EdgeInsets.fromLTRB(15, 2, 15, 6),
          decoration: const BoxDecoration(
            color: AppColors.surface,
            borderRadius: AppRadius.card,
            border: Border.fromBorderSide(BorderSide(color: AppColors.border)),
            boxShadow: AppShadows.card,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(0, 15, 0, 4),
                child: Text(
                  LocaleKeys.analytics_top_categories.tr().toUpperCase(),
                  style: AppTextStyles.eyebrow.copyWith(
                    color: AppColors.faint,
                  ),
                ),
              ),
              for (final segment in segments) _CategoryRow(segment: segment),
            ],
          ),
        );
      },
    );
  }
}

class _CategoryRow extends StatelessWidget {
  const _CategoryRow({required this.segment});

  final CategoryBreakdown segment;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 11),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                segment.label.name,
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                  color: AppColors.fg,
                ),
              ),
              Text(
                CurrencyFormatter.formatNumber(segment.amount),
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: AppColors.fg,
                  fontFeatures: [FontFeature.tabularFigures()],
                ),
              ),
            ],
          ),
          const SizedBox(height: 7),
          ClipRRect(
            borderRadius: BorderRadius.circular(3.5),
            child: Container(
              height: 7,
              color: AppColors.bg,
              alignment: Alignment.centerLeft,
              child: FractionallySizedBox(
                widthFactor: segment.pct.clamp(0.0, 1.0),
                child: Container(color: AppColors.fromHex(segment.label.color)),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
