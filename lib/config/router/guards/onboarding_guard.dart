import 'package:auto_route/auto_route.dart';
import 'package:injectable/injectable.dart';
import 'package:money_wise/config/router/app_router.gr.dart';
import 'package:money_wise/core/preferences/user_preferences_service.dart';

/// Redirects to onboarding until the user has completed it.
@singleton
class OnboardingGuard extends AutoRouteGuard {
  OnboardingGuard(this._prefs);

  final UserPreferencesService _prefs;

  @override
  void onNavigation(NavigationResolver resolver, StackRouter router) {
    if (_prefs.onboardingComplete) {
      resolver.next();
    } else {
      resolver.redirectUntil(const OnboardingRoute());
    }
  }
}
