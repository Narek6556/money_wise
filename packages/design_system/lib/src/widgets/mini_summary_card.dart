import 'package:flutter/material.dart';

import '../tokens/app_colors.dart';
import '../tokens/app_radius.dart';
import '../tokens/app_shadows.dart';
import '../tokens/app_spacing.dart';
import '../tokens/app_text_styles.dart';
import '../tokens/currency_formatter.dart';

/// Compact financial summary card used in a 2-column row on Home
/// (Expected income | Total expenses).
class MiniSummaryCard extends StatelessWidget {
  const MiniSummaryCard({
    super.key,
    required this.eyebrow,
    required this.amount,
    this.currencySuffix = 'AMD',
    this.onTap,
  });

  final String eyebrow;
  final int amount;
  final String currencySuffix;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final amountStyle = AppTextStyles.amountMini.copyWith(color: AppColors.fg);
    final card = Container(
      padding: AppSpacing.cardPaddingMini,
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
            eyebrow.toUpperCase(),
            style: AppTextStyles.eyebrow.copyWith(color: AppColors.faint),
          ),
          const SizedBox(height: AppSpacing.s9),
          Text.rich(
            TextSpan(
              text: CurrencyFormatter.formatNumber(amount),
              style: amountStyle,
              children: [
                WidgetSpan(child: const SizedBox(width: 3)),
                TextSpan(
                  text: currencySuffix,
                  style: TextStyle(
                    fontSize: amountStyle.fontSize! * 0.62,
                    fontWeight: FontWeight.w600,
                    color: AppColors.muted,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
    if (onTap == null) return card;
    return GestureDetector(
      onTap: onTap,
      child: card,
    );
  }
}
