import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import 'package:money_wise/features/expenses/presentation/store/expense_store.dart';
import 'package:money_wise/generated/locale_keys.g.dart';
import 'package:money_wise/shared/widgets/label_filter_row.dart';
import 'package:provider/provider.dart';

/// Category filter chips for the current period — hidden when there's
/// nothing to filter, same as the Dashboard's recent-expenses chip row.
class ExpensesCategoryChips extends HookWidget {
  const ExpensesCategoryChips({super.key});

  @override
  Widget build(BuildContext context) {
    final store = context.read<ExpenseStore>();
    return Observer(
      builder: (context) {
        if (!store.hasExpenses) return const SizedBox.shrink();
        return LabelFilterRow(
          allLabel: LocaleKeys.dashboard_all_labels.tr(),
          labels: store.filterLabels,
          activeLabelId: store.activeLabelId,
          onSelect: store.selectLabel,
        );
      },
    );
  }
}
