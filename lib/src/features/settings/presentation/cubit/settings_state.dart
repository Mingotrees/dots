import '../../domain/entities/settings_preferences.dart';

class SettingsState {
  final bool isLoading;
  final SettingsPreferences preferences;
  final String? errorMessage;

  const SettingsState({
    this.isLoading = false,
    this.preferences = const SettingsPreferences(),
    this.errorMessage,
  });

  SettingsState copyWith({
    bool? isLoading,
    SettingsPreferences? preferences,
    String? errorMessage,
  }) {
    return SettingsState(
      isLoading: isLoading ?? this.isLoading,
      preferences: preferences ?? this.preferences,
      errorMessage: errorMessage,
    );
  }
}
