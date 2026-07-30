import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import 'package:money_wise/features/analytics/presentation/store/analytics_store.dart';
import 'package:money_wise/shared/widgets/chevron_button.dart';
import 'package:money_wise_design_system/design_system.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import 'package:provider/provider.dart';

/// Prev/next month arrows around a plain (non-tappable) label — Analytics is
/// read-only, so unlike Expenses' [PeriodNavigator] the label doesn't open a
/// picker.
class AnalyticsMonthNavigator extends HookWidget {
  const AnalyticsMonthNavigator({super.key});

  @override
  Widget build(BuildContext context) {
    final store = context.read<AnalyticsStore>();
    return Observer(
      builder: (context) => Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          ChevronButton(
            icon: PhosphorIconsRegular.caretLeft,
            onTap: store.prevMonth,
          ),
          const SizedBox(width: 14),
          Text(
            DateFormat.yMMMM(
              context.locale.languageCode,
            ).format(store.selectedMonth),
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              letterSpacing: -0.16,
              color: AppColors.fg,
            ),
          ),
          const SizedBox(width: 14),
          ChevronButton(
            icon: PhosphorIconsRegular.caretRight,
            onTap: store.nextMonth,
          ),
        ],
      ),
    );
  }
}
