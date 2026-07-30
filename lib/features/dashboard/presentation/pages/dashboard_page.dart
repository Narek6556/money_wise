import 'package:auto_route/auto_route.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:money_wise/config/di/injection.dart';
import 'package:money_wise/features/dashboard/presentation/store/dashboard_store.dart';
import 'package:money_wise/features/dashboard/presentation/widgets/actual_income_section.dart';
import 'package:money_wise/features/dashboard/presentation/widgets/dashboard_fab.dart';
import 'package:money_wise/features/dashboard/presentation/widgets/dashboard_month_selector.dart';
import 'package:money_wise/features/dashboard/presentation/widgets/expected_income_card.dart';
import 'package:money_wise/features/dashboard/presentation/widgets/recent_expenses_section.dart';
import 'package:money_wise/features/dashboard/presentation/widgets/savings_section.dart';
import 'package:money_wise/features/dashboard/presentation/widgets/total_expenses_card.dart';
import 'package:money_wise/shared/widgets/top_toast.dart';
import 'package:money_wise_design_system/design_system.dart';
import 'package:provider/provider.dart';

@RoutePage()
class DashboardPage extends HookWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Provider<DashboardStore>(
      create: (_) => getIt<DashboardStore>(),
      dispose: (_, store) => store.dispose(),
      child: const _DashboardView(),
    );
  }
}

class _DashboardView extends HookWidget {
  const _DashboardView();

  @override
  Widget build(BuildContext context) {
    final store = context.read<DashboardStore>();

    useEffect(() {
      final sub = store.errors$.listen((msg) {
        if (context.mounted) showTopToast(context, msg.tr());
      });
      return sub.cancel;
    }, [store]);

    return Scaffold(
      backgroundColor: AppColors.bg,
      floatingActionButton: const DashboardFab(),
      body: Stack(
        children: [
          SafeArea(
            top: false,
            child: CustomScrollView(
              slivers: [
                SliverPadding(
                  padding: EdgeInsets.only(
                    top: TopScrollBlur.contentTopPadding(
                      context,
                      extra: AppSpacing.s8,
                    ),
                  ),
                  sliver: const SliverToBoxAdapter(
                    child: Padding(
                      padding: AppSpacing.pagePadding,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          DashboardMonthSelector(),
                          SizedBox(height: AppSpacing.s16),
                          Row(
                            children: [
                              Expanded(child: ExpectedIncomeCard()),
                              SizedBox(width: AppSpacing.s11),
                              Expanded(child: TotalExpensesCard()),
                            ],
                          ),
                          SizedBox(height: AppSpacing.s11),
                          ActualIncomeSection(),
                          SizedBox(height: AppSpacing.s11),
                          SavingsSection(),
                        ],
                      ),
                    ),
                  ),
                ),
                const SliverToBoxAdapter(
                  child: Padding(
                    padding: EdgeInsets.only(top: AppSpacing.s20),
                    child: RecentExpensesSection(),
                  ),
                ),
                const SliverToBoxAdapter(child: SizedBox(height: 100)),
              ],
            ),
          ),
          // const TopScrollBlur(),
        ],
      ),
    );
  }
}
