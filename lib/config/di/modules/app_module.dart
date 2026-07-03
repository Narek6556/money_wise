import 'package:injectable/injectable.dart';
import 'package:money_wise/config/router/app_router.dart';
import 'package:money_wise/config/router/guards/onboarding_guard.dart';
import 'package:money_wise_database/money_wise_database.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// External / async dependencies that injectable cannot construct on its own.
@module
abstract class AppModule {
  @singleton
  AppDatabase get database => AppDatabase();

  @preResolve
  @singleton
  Future<SharedPreferences> get prefs => SharedPreferences.getInstance();

  @singleton
  AppRouter router(OnboardingGuard guard) => AppRouter(guard);
}
