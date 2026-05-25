import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/entities/settings_preferences.dart';
import '../../domain/usecases/get_settings_preferences.dart';
import '../../domain/usecases/initialize_notifications.dart';
import '../../domain/usecases/update_push_notifications.dart';
import '../../domain/usecases/update_settings_preferences.dart';
import '../../domain/usecases/update_weekly_summary.dart';
import 'settings_state.dart';

class SettingsCubit extends Cubit<SettingsState> {
  final GetSettingsPreferences getSettingsPreferences;
  final UpdateSettingsPreferences updateSettingsPreferences;
  final InitializeNotifications initializeNotifications;
  final UpdatePushNotifications updatePushNotifications;
  final UpdateWeeklySummary updateWeeklySummary;
  String? _initializedUid;

  SettingsCubit({
    required this.getSettingsPreferences,
    required this.updateSettingsPreferences,
    required this.initializeNotifications,
    required this.updatePushNotifications,
    required this.updateWeeklySummary,
  }) : super(const SettingsState());

  Future<void> load() async {
    emit(state.copyWith(isLoading: true, errorMessage: null));

    try {
      final preferences = await getSettingsPreferences();
      emit(state.copyWith(isLoading: false, preferences: preferences));
    } catch (e) {
      emit(state.copyWith(isLoading: false, errorMessage: e.toString()));
    }
  }

  Future<void> initializeForUser(String uid) async {
    if (_initializedUid == uid) return;
    _initializedUid = uid;
    try {
      await initializeNotifications(uid);
    } catch (e) {
      emit(state.copyWith(errorMessage: e.toString()));
    }
  }

  Future<void> setPushNotifications(String uid, bool value) async {
    await _update(state.preferences.copyWith(pushNotifications: value));
    try {
      await updatePushNotifications(uid, value);
    } catch (e) {
      emit(state.copyWith(errorMessage: e.toString()));
    }
  }

  Future<void> setWeeklySummary(String uid, bool value) async {
    await _update(state.preferences.copyWith(weeklySummary: value));
    try {
      await updateWeeklySummary(uid, value);
    } catch (e) {
      emit(state.copyWith(errorMessage: e.toString()));
    }
  }

  Future<void> _update(SettingsPreferences preferences) async {
    emit(state.copyWith(preferences: preferences, errorMessage: null));

    try {
      await updateSettingsPreferences(preferences);
    } catch (e) {
      emit(state.copyWith(errorMessage: e.toString()));
    }
  }
}
