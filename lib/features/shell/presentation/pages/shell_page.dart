import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:money_wise/config/router/app_router.gr.dart';
import 'package:money_wise/features/shell/presentation/widgets/app_bottom_nav.dart';

/// Bottom-tab shell hosting Dashboard, Expenses, and Analytics.
@RoutePage()
class ShellPage extends HookWidget {
  const ShellPage({super.key});

  @override
  Widget build(BuildContext context) {
    return AutoTabsScaffold(
      extendBody: false,
      routes: const [DashboardRoute(), ExpensesListRoute(), AnalyticsRoute()],
      bottomNavigationBuilder: (context, tabsRouter) {
        return AppBottomNav(
          activeIndex: tabsRouter.activeIndex,
          onTabSelected: tabsRouter.setActiveIndex,
          tabsRouter: tabsRouter,
        );
      },
    );
  }
}
