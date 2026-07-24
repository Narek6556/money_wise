import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import 'package:money_wise/features/dashboard/presentation/store/dashboard_store.dart';
import 'package:money_wise/generated/locale_keys.g.dart';
import 'package:money_wise_design_system/design_system.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import 'package:provider/provider.dart';

/// Card showing this month's savings, trend, status copy, and (if set) the
/// savings goal progress bar. Tapping the goal row opens the goal sheet.
class SavingsSection extends HookWidget {
  const SavingsSection({super.key});

  @override
  Widget build(BuildContext context) {
    final store = context.read<DashboardStore>();
    return Observer(
      builder: (context) {
        final status = store.savingsStatus;
        final savingsGoal = store.savingsGoal;
        final goalProgress = store.goalProgress;

        final (Gradient? gradient, Color border, Color text) = switch (
          status) {
          SavingsStatus.positive => (
            const LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [AppColors.successBg, AppColors.surface],
            ),
            AppColors.successBd,
            AppColors.success,
          ),
          SavingsStatus.negative => (
            const LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [AppColors.errorBg, AppColors.surface],
            ),
            AppColors.errorBd,
            AppColors.error,
          ),
          SavingsStatus.neutral => (null, AppColors.border, AppColors.muted),
        };
        final trend = switch (status) {
          SavingsStatus.positive => '↑',
          SavingsStatus.negative => '↓',
          SavingsStatus.neutral => '·',
        };
        final statusText = switch (status) {
          SavingsStatus.positive when store.savingsIsEstimated =>
            LocaleKeys.dashboard_status_estimated.tr(
              args: [CurrencyFormatter.formatNumber(store.expectedIncome)],
            ),
          SavingsStatus.positive => LocaleKeys.dashboard_status_on_track.tr(),
          SavingsStatus.negative =>
            LocaleKeys.dashboard_status_overspending.tr(),
          SavingsStatus.neutral =>
            LocaleKeys.dashboard_status_breaking_even.tr(),
        };

        return Container(
          padding: AppSpacing.cardPaddingSavings,
          decoration: BoxDecoration(
            color: gradient == null ? AppColors.surface : null,
            gradient: gradient,
            border: Border.all(color: border),
            borderRadius: AppRadius.card,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    LocaleKeys.dashboard_savings_this_month.tr().toUpperCase(),
                    style: AppTextStyles.eyebrow.copyWith(
                      color: AppColors.muted,
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 5,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.6),
                      borderRadius: BorderRadius.circular(17),
                    ),
                    child: Text(
                      '$trend ${store.savingsRatePct.abs()}% ${LocaleKeys.dashboard_rate_suffix.tr()}',
                      style: AppTextStyles.savingsTrend.copyWith(color: text),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Text.rich(
                TextSpan(
                  text: CurrencyFormatter.formatNumber(store.savings),
                  style: AppTextStyles.amountHero.copyWith(
                    color: AppColors.fg,
                  ),
                  children: [
                    const WidgetSpan(child: SizedBox(width: 4)),
                    TextSpan(
                      text: 'AMD',
                      style: TextStyle(
                        fontSize: AppTextStyles.amountHero.fontSize! * 0.62,
                        fontWeight: FontWeight.w600,
                        color: AppColors.muted,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 8),
              Text(
                statusText,
                style: AppTextStyles.savingsStatus.copyWith(color: text),
              ),
              GestureDetector(
                onTap: store.onSavingsGoalTap,
                child: Container(
                  margin: const EdgeInsets.only(top: 14),
                  padding: const EdgeInsets.only(top: 14),
                  decoration: BoxDecoration(
                    border: Border(top: BorderSide(color: border)),
                  ),
                  child: savingsGoal != null && savingsGoal > 0
                      ? Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              mainAxisAlignment:
                                  MainAxisAlignment.spaceBetween,
                              crossAxisAlignment: CrossAxisAlignment.baseline,
                              textBaseline: TextBaseline.alphabetic,
                              children: [
                                Text.rich(
                                  TextSpan(
                                    text:
                                        '${LocaleKeys.dashboard_savings_goal.tr()} · ',
                                    style: AppTextStyles.goalLabel.copyWith(
                                      color: AppColors.muted,
                                    ),
                                    children: [
                                      TextSpan(
                                        text:
                                            '${CurrencyFormatter.formatNumber(savingsGoal)} AMD',
                                        style: AppTextStyles.goalLabel
                                            .copyWith(
                                          color: AppColors.fgSoft,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                Text(
                                  '${(goalProgress * 100).round()}%',
                                  style: AppTextStyles.goalPct.copyWith(
                                    color: AppColors.accent,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 9),
                            ClipRRect(
                              borderRadius: BorderRadius.circular(4),
                              child: Container(
                                height: 8,
                                color: Colors.white.withValues(alpha: 0.65),
                                alignment: Alignment.centerLeft,
                                child: FractionallySizedBox(
                                  widthFactor: goalProgress,
                                  child: Container(
                                    decoration: const BoxDecoration(
                                      gradient: LinearGradient(
                                        colors: [
                                          AppColors.accent,
                                          AppColors.accent2,
                                        ],
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        )
                      : Row(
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
                              LocaleKeys.dashboard_set_savings_goal.tr(),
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
        );
      },
    );
  }
}
