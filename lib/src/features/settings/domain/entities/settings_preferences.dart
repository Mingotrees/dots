class SettingsPreferences {
  final bool pushNotifications;
  final bool weeklySummary;

  const SettingsPreferences({
    this.pushNotifications = true,
    this.weeklySummary = false,
  });

  SettingsPreferences copyWith({
    bool? pushNotifications,
    bool? weeklySummary,
  }) {
    return SettingsPreferences(
      pushNotifications: pushNotifications ?? this.pushNotifications,
      weeklySummary: weeklySummary ?? this.weeklySummary,
    );
  }
}
