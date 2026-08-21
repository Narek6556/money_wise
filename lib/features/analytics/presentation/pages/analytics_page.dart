import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:money_wise/config/di/injection.dart';
import 'package:money_wise/features/analytics/presentation/store/analytics_store.dart';
import 'package:money_wise/features/analytics/presentation/widgets/analytics_month_navigator.dart';
import 'package:money_wise/features/analytics/presentation/widgets/analytics_summary_row.dart';
import 'package:money_wise/features/analytics/presentation/widgets/monthly_savings_card.dart';
import 'package:money_wise/features/analytics/presentation/widgets/spending_by_category_card.dart';
import 'package:money_wise/features/analytics/presentation/widgets/top_categories_card.dart';
import 'package:money_wise_design_system/design_system.dart';
import 'package:provider/provider.dart';

@RoutePage()
class AnalyticsPage extends HookWidget {
  const AnalyticsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Provider<AnalyticsStore>(
      create: (_) => getIt<AnalyticsStore>(),
      dispose: (_, store) => store.dispose(),
      child: const _AnalyticsView(),
    );
  }
}

class _AnalyticsView extends HookWidget {
  const _AnalyticsView();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bg,
      body: Stack(
        children: [
          SafeArea(
            top: false,
            child: CustomScrollView(
              slivers: [
                SliverPadding(
                  padding: EdgeInsets.fromLTRB(
                    AppSpacing.s18,
                    TopScrollBlur.contentTopPadding(
                      context,
                      extra: AppSpacing.s8,
                    ),
                    AppSpacing.s18,
                    100,
                  ),
                  sliver: const SliverToBoxAdapter(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        AnalyticsMonthNavigator(),
                        SizedBox(height: AppSpacing.s20),
                        AnalyticsSummaryRow(),
                        SizedBox(height: 14),
                        SpendingByCategoryCard(),
                        SizedBox(height: 14),
                        MonthlySavingsCard(),
                        SizedBox(height: 14),
                        TopCategoriesCard(),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
          // const TopScrollBlur(),
        ],
      ),
    );
  }
}
