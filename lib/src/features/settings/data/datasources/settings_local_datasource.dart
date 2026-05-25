import 'package:shared_preferences/shared_preferences.dart';

import '../../domain/entities/settings_preferences.dart';

class SettingsLocalDatasource {
  static const _pushNotificationsKey = 'settings_push_notifications';
  static const _weeklySummaryKey = 'settings_weekly_summary';

  final SharedPreferences _prefs;

  SettingsLocalDatasource(this._prefs);

  SettingsPreferences readPreferences() {
    return SettingsPreferences(
      pushNotifications: _prefs.getBool(_pushNotificationsKey) ?? true,
      weeklySummary: _prefs.getBool(_weeklySummaryKey) ?? false,
    );
  }

  Future<void> writePreferences(SettingsPreferences preferences) async {
    await _prefs.setBool(
      _pushNotificationsKey,
      preferences.pushNotifications,
    );
    await _prefs.setBool(_weeklySummaryKey, preferences.weeklySummary);
  }
}
