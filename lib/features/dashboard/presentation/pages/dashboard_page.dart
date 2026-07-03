import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import 'package:money_wise/config/di/injection.dart';
import 'package:money_wise/config/router/app_router.gr.dart';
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
              Align(
                alignment: Alignment.centerRight,
                child: IconButton(
                  icon: const Icon(
                    Icons.settings_outlined,
                    color: AppColors.muted,
                  ),
                  onPressed: () => context.router.push(const SettingsRoute()),
                ),
              ),
              Observer(
                builder: (context) => MonthSelector(
                  label: store.monthLabel,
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
                        eyebrow: 'Expected income',
                        amount: store.expectedIncome,
                      ),
                    ),
                    const SizedBox(width: AppSpacing.s11),
                    Expanded(
                      child: MiniSummaryCard(
                        eyebrow: 'Total expenses',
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
