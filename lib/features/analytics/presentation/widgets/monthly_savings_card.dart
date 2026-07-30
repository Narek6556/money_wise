import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import 'package:money_wise/features/analytics/presentation/store/analytics_store.dart';
import 'package:money_wise/generated/locale_keys.g.dart';
import 'package:money_wise_design_system/design_system.dart';
import 'package:provider/provider.dart';

/// Trailing months' savings (income − expenses) as a bar chart, bars
/// growing up (green) or down (red) from a zero line.
class MonthlySavingsCard extends HookWidget {
  const MonthlySavingsCard({super.key});

  @override
  Widget build(BuildContext context) {
    final store = context.read<AnalyticsStore>();
    return Observer(
      builder: (context) {
        final history = store.savingsHistory;
        final latest = history.isEmpty ? 0 : history.last.savings;
        final latestColor =
            latest >= 0 ? AppColors.success : AppColors.error;
        final locale = context.locale.languageCode;

        return Container(
          padding: const EdgeInsets.fromLTRB(18, 18, 18, 16),
          decoration: const BoxDecoration(
            color: AppColors.surface,
            borderRadius: AppRadius.card,
            border: Border.fromBorderSide(BorderSide(color: AppColors.border)),
            boxShadow: AppShadows.card,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.baseline,
                textBaseline: TextBaseline.alphabetic,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    LocaleKeys.analytics_monthly_savings.tr().toUpperCase(),
                    style: AppTextStyles.eyebrow.copyWith(
                      color: AppColors.faint,
                    ),
                  ),
                  if (history.isNotEmpty)
                    Text(
                      '${latest >= 0 ? '+' : '−'}'
                      '${CurrencyFormatter.formatNumber(latest.abs())} AMD',
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        color: latestColor,
                      ),
                    ),
                ],
              ),
              const SizedBox(height: 16),
              if (history.isEmpty)
                const SizedBox(height: 120)
              else
                _SavingsBars(history: history, locale: locale),
            ],
          ),
        );
      },
    );
  }
}

class _SavingsBars extends StatelessWidget {
  const _SavingsBars({required this.history, required this.locale});

  final List<MonthSavings> history;
  final String locale;

  @override
  Widget build(BuildContext context) {
    final maxAbs = history
        .map((h) => h.savings.abs())
        .fold(1, (max, v) => v > max ? v : max);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // Pure bar + zero-line area — its vertical center is the zero line,
        // so each bar's own top/bottom-half split lines up with it exactly.
        SizedBox(
          height: 100,
          child: Stack(
            children: [
              const Align(
                alignment: Alignment.center,
                child: SizedBox(
                  height: 1,
                  child: ColoredBox(color: AppColors.border),
                ),
              ),
              Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  for (final month in history)
                    Expanded(
                      child: _SavingsBar(monthSavings: month, maxAbs: maxAbs),
                    ),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: 6),
        Row(
          children: [
            for (final month in history)
              Expanded(
                child: Center(
                  child: Text(
                    DateFormat.MMM(locale).format(month.month),
                    style: const TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w500,
                      color: AppColors.faint,
                    ),
                  ),
                ),
              ),
          ],
        ),
      ],
    );
  }
}

/// One bar, positioned within the full zero-line area so a positive bar's
/// bottom edge and a negative bar's top edge both sit exactly on the
/// vertical center — the zero line.
///
/// Uses [LayoutBuilder] + an explicit pixel height for the bar rather than
/// [FractionallySizedBox], because a `Column`'s non-flex children (the label
/// above/below the bar) are measured with an unbounded main-axis constraint,
/// which `FractionallySizedBox.heightFactor` cannot resolve against.
class _SavingsBar extends StatelessWidget {
  const _SavingsBar({required this.monthSavings, required this.maxAbs});

  final MonthSavings monthSavings;
  final int maxAbs;

  /// Roughly the amount label's height plus the gap above/below the bar.
  static const double _labelReserve = 18;

  @override
  Widget build(BuildContext context) {
    final positive = monthSavings.savings >= 0;
    final color = positive ? AppColors.success : AppColors.error;
    final fraction = (monthSavings.savings.abs() / maxAbs).clamp(0.1, 1.0);

    final amountLabel = Text(
      '${positive ? '+' : '−'}'
      '${CurrencyFormatter.formatNumber(monthSavings.savings.abs())}',
      style: TextStyle(
        fontSize: 10.5,
        fontWeight: FontWeight.w600,
        color: color,
      ),
    );

    Widget bar(double height) => Container(
          height: height,
          margin: const EdgeInsets.symmetric(horizontal: 4),
          decoration: BoxDecoration(
            color: color,
            borderRadius: positive
                ? const BorderRadius.vertical(
                    top: Radius.circular(8),
                    bottom: Radius.circular(3),
                  )
                : const BorderRadius.vertical(
                    top: Radius.circular(3),
                    bottom: Radius.circular(8),
                  ),
          ),
        );

    return LayoutBuilder(
      builder: (context, constraints) {
        final halfHeight = constraints.maxHeight / 2;
        final barHeight = (halfHeight - _labelReserve).clamp(0.0, halfHeight) *
            fraction;

        return Stack(
          children: [
            if (positive)
              Positioned(
                left: 0,
                right: 0,
                bottom: halfHeight,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    amountLabel,
                    const SizedBox(height: 4),
                    bar(barHeight),
                  ],
                ),
              )
            else
              Positioned(
                left: 0,
                right: 0,
                top: halfHeight,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    bar(barHeight),
                    const SizedBox(height: 4),
                    amountLabel,
                  ],
                ),
              ),
          ],
        );
      },
    );
  }
}
