import 'package:auto_route/auto_route.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:money_wise/generated/locale_keys.g.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import 'package:money_wise/config/di/injection.dart';
import 'package:money_wise/features/dashboard/presentation/store/dashboard_store.dart';
import 'package:money_wise/shared/widgets/month_selector.dart';
import 'package:money_wise_design_system/design_system.dart';
import 'package:provider/provider.dart';

@RoutePage()
class DashboardPage extends HookWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Provider<DashboardStore>(
      create: (_) => getIt<DashboardStore>(),
      dispose: (_, state) => state.dispose(),
      child: const _DashboardView(),
    );
  }
}

class _DashboardView extends HookWidget {
  const _DashboardView();

  @override
  Widget build(BuildContext context) {
    final store = context.read<DashboardStore>();
    return Scaffold(
      backgroundColor: AppColors.bg,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(
            AppSpacing.s18,
            AppSpacing.s8,
            AppSpacing.s18,
            AppSpacing.s20,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Observer(
                builder: (context) => MonthSelector(
                  label: DateFormat.yMMMM(context.locale.languageCode)
                      .format(store.selectedMonth),
                  onPrevious: store.prevMonth,
                  onNext: store.nextMonth,
                  canGoNext: store.canGoNext,
                ),
              ),
              const SizedBox(height: AppSpacing.s16),
              Observer(
                builder: (context) => Row(
                  children: [
                    Expanded(
                      child: MiniSummaryCard(
                        eyebrow: LocaleKeys.dashboard_expected_income.tr(),
                        amount: store.expectedIncome,
                      ),
                    ),
                    const SizedBox(width: AppSpacing.s11),
                    Expanded(
                      child: MiniSummaryCard(
                        eyebrow: LocaleKeys.dashboard_total_expenses.tr(),
                        amount: store.totalExpenses,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
