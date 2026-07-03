import 'package:injectable/injectable.dart';
import 'package:money_wise/core/preferences/user_preferences_service.dart';

/// Wraps [UserPreferencesService] and hosts settings-level operations.
@singleton
class SettingsService {
  SettingsService(this._prefs);

  final UserPreferencesService _prefs;

  bool get onboardingComplete => _prefs.onboardingComplete;
}
