import '../entities/settings_preferences.dart';
import '../repositories/settings_repository.dart';

class UpdateSettingsPreferences {
  final SettingsRepository _repository;

  UpdateSettingsPreferences(this._repository);

  Future<void> call(SettingsPreferences preferences) {
    return _repository.updatePreferences(preferences);
  }
}
