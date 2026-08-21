// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;
import 'package:money_wise/config/di/modules/app_module.dart' as _i764;
import 'package:money_wise/config/router/app_navigator.dart' as _i344;
import 'package:money_wise/config/router/app_router.dart' as _i809;
import 'package:money_wise/config/router/guards/onboarding_guard.dart' as _i489;
import 'package:money_wise/core/preferences/user_preferences_service.dart'
    as _i33;
import 'package:money_wise/features/analytics/domain/analytics_service.dart'
    as _i928;
import 'package:money_wise/features/analytics/presentation/store/analytics_store.dart'
    as _i482;
import 'package:money_wise/features/dashboard/domain/dashboard_service.dart'
    as _i594;
import 'package:money_wise/features/dashboard/presentation/store/dashboard_store.dart'
    as _i309;
import 'package:money_wise/features/expenses/data/expense_repository.dart'
    as _i227;
import 'package:money_wise/features/expenses/domain/expense_service.dart'
    as _i110;
import 'package:money_wise/features/expenses/presentation/store/expense_detail_store.dart'
    as _i385;
import 'package:money_wise/features/expenses/presentation/store/expense_store.dart'
    as _i556;
import 'package:money_wise/features/income/data/income_repository.dart'
    as _i251;
import 'package:money_wise/features/income/domain/use_cases/add_income_entry_use_case.dart'
    as _i1001;
import 'package:money_wise/features/income/domain/use_cases/get_monthly_income_use_case.dart'
    as _i795;
import 'package:money_wise/features/income/domain/use_cases/remove_income_entry_use_case.dart'
    as _i742;
import 'package:money_wise/features/income/domain/use_cases/set_expected_income_use_case.dart'
    as _i494;
import 'package:money_wise/features/income/domain/use_cases/set_savings_goal_use_case.dart'
    as _i922;
import 'package:money_wise/features/income/domain/use_cases/watch_income_entries_use_case.dart'
    as _i200;
import 'package:money_wise/features/labels/data/label_repository.dart' as _i168;
import 'package:money_wise/features/labels/domain/label_service.dart' as _i224;
import 'package:money_wise/features/labels/presentation/store/label_store.dart'
    as _i894;
import 'package:money_wise/features/settings/domain/settings_service.dart'
    as _i551;
import 'package:money_wise/shared/services/event_bus.dart' as _i596;
import 'package:money_wise_database/money_wise_database.dart' as _i103;
import 'package:shared_preferences/shared_preferences.dart' as _i460;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  Future<_i174.GetIt> init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) async {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    final appModule = _$AppModule();
    gh.singleton<_i103.AppDatabase>(() => appModule.database);
    await gh.singletonAsync<_i460.SharedPreferences>(
      () => appModule.prefs,
      preResolve: true,
    );
    gh.singleton<_i928.AnalyticsService>(() => _i928.AnalyticsService());
    gh.singleton<_i594.DashboardService>(() => _i594.DashboardService());
    gh.singleton<_i596.EventBus>(() => _i596.EventBus());
    gh.lazySingleton<_i227.ExpenseRepository>(
      () => _i227.ExpenseRepository(gh<_i103.AppDatabase>()),
    );
    gh.lazySingleton<_i251.IncomeRepository>(
      () => _i251.IncomeRepository(gh<_i103.AppDatabase>()),
    );
    gh.lazySingleton<_i168.LabelRepository>(
      () => _i168.LabelRepository(gh<_i103.AppDatabase>()),
    );
    gh.lazySingleton<_i33.UserPreferencesService>(
      () => _i33.UserPreferencesService(gh<_i460.SharedPreferences>()),
    );
    gh.singleton<_i489.OnboardingGuard>(
      () => _i489.OnboardingGuard(gh<_i33.UserPreferencesService>()),
    );
    gh.singleton<_i551.SettingsService>(
      () => _i551.SettingsService(gh<_i33.UserPreferencesService>()),
    );
    gh.singleton<_i224.LabelService>(
      () => _i224.LabelService(gh<_i168.LabelRepository>()),
    );
    gh.singleton<_i110.ExpenseService>(
      () => _i110.ExpenseService(
        gh<_i227.ExpenseRepository>(),
        gh<_i596.EventBus>(),
      ),
    );
    gh.factory<_i1001.AddIncomeEntryUseCase>(
      () => _i1001.AddIncomeEntryUseCase(gh<_i251.IncomeRepository>()),
    );
    gh.factory<_i795.GetMonthlyIncomeUseCase>(
      () => _i795.GetMonthlyIncomeUseCase(gh<_i251.IncomeRepository>()),
    );
    gh.factory<_i742.RemoveIncomeEntryUseCase>(
      () => _i742.RemoveIncomeEntryUseCase(gh<_i251.IncomeRepository>()),
    );
    gh.factory<_i494.SetExpectedIncomeUseCase>(
      () => _i494.SetExpectedIncomeUseCase(gh<_i251.IncomeRepository>()),
    );
    gh.factory<_i922.SetSavingsGoalUseCase>(
      () => _i922.SetSavingsGoalUseCase(gh<_i251.IncomeRepository>()),
    );
    gh.factory<_i200.WatchIncomeEntriesUseCase>(
      () => _i200.WatchIncomeEntriesUseCase(gh<_i251.IncomeRepository>()),
    );
    gh.singleton<_i809.AppRouter>(
      () => appModule.router(gh<_i489.OnboardingGuard>()),
    );
    gh.singleton<_i344.AppNavigator>(
      () => _i344.AppNavigator(gh<_i809.AppRouter>()),
    );
    gh.factory<_i556.ExpenseStore>(
      () => _i556.ExpenseStore(
        gh<_i110.ExpenseService>(),
        gh<_i224.LabelService>(),
        gh<_i344.AppNavigator>(),
      ),
    );
    gh.factory<_i482.AnalyticsStore>(
      () => _i482.AnalyticsStore(
        gh<_i110.ExpenseService>(),
        gh<_i224.LabelService>(),
        gh<_i795.GetMonthlyIncomeUseCase>(),
        gh<_i200.WatchIncomeEntriesUseCase>(),
      ),
    );
    gh.factory<_i894.LabelStore>(
      () => _i894.LabelStore(gh<_i224.LabelService>()),
    );
    gh.factory<_i385.ExpenseDetailStore>(
      () => _i385.ExpenseDetailStore(
        gh<_i110.ExpenseService>(),
        gh<_i224.LabelService>(),
        gh<_i344.AppNavigator>(),
      ),
    );
    gh.factory<_i309.DashboardStore>(
      () => _i309.DashboardStore(
        gh<_i110.ExpenseService>(),
        gh<_i795.GetMonthlyIncomeUseCase>(),
        gh<_i494.SetExpectedIncomeUseCase>(),
        gh<_i224.LabelService>(),
        gh<_i200.WatchIncomeEntriesUseCase>(),
        gh<_i1001.AddIncomeEntryUseCase>(),
        gh<_i742.RemoveIncomeEntryUseCase>(),
        gh<_i922.SetSavingsGoalUseCase>(),
        gh<_i344.AppNavigator>(),
      ),
    );
    return this;
  }
}

class _$AppModule extends _i764.AppModule {}
