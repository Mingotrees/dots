import '../entities/settings_preferences.dart';
import '../repositories/settings_repository.dart';

class GetSettingsPreferences {
  final SettingsRepository _repository;

  GetSettingsPreferences(this._repository);

  Future<SettingsPreferences> call() {
    return _repository.getPreferences();
  }
}
