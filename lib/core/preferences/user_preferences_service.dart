import 'package:injectable/injectable.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// The only place raw [SharedPreferences] is touched.
@lazySingleton
class UserPreferencesService {
  UserPreferencesService(this._prefs);

  final SharedPreferences _prefs;

  static const String _kOnboardingComplete = 'onboarding_complete';

  bool get onboardingComplete =>
      _prefs.getBool(_kOnboardingComplete) ?? false;

  Future<void> setOnboardingComplete(bool value) =>
      _prefs.setBool(_kOnboardingComplete, value);
}
