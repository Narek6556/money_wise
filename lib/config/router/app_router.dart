import 'package:auto_route/auto_route.dart';
import 'package:money_wise/config/router/app_router.gr.dart';
import 'package:money_wise/config/router/guards/onboarding_guard.dart';

@AutoRouterConfig(replaceInRouteName: 'Page,Route')
class AppRouter extends RootStackRouter {
  AppRouter(this._onboardingGuard);

  final OnboardingGuard _onboardingGuard;

  @override
  List<AutoRoute> get routes => [
        AutoRoute(
          page: ShellRoute.page,
          initial: true,
          guards: [_onboardingGuard],
          children: [
            AutoRoute(page: DashboardRoute.page),
            AutoRoute(page: ExpensesListRoute.page),
            AutoRoute(page: AnalyticsRoute.page),
          ],
        ),
        AutoRoute(page: OnboardingRoute.page),
        AutoRoute(page: AddExpenseRoute.page),
        AutoRoute(page: ExpenseDetailRoute.page),
        AutoRoute(page: MonthlyIncomeRoute.page),
        AutoRoute(page: LabelsRoute.page),
        AutoRoute(page: LabelFormRoute.page),
        AutoRoute(page: SettingsRoute.page),
      ];
}
