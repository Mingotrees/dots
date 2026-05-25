import '../../domain/entities/settings_preferences.dart';
import '../../domain/repositories/settings_repository.dart';
import '../datasources/settings_local_datasource.dart';

class SettingsRepositoryImpl implements SettingsRepository {
  final SettingsLocalDatasource _datasource;

  SettingsRepositoryImpl(this._datasource);

  @override
  Future<SettingsPreferences> getPreferences() async {
    return _datasource.readPreferences();
  }

  @override
  Future<void> updatePreferences(SettingsPreferences preferences) {
    return _datasource.writePreferences(preferences);
  }
}
