import 'package:cinescope/core/services/prefs_service.dart';
import 'package:cinescope/features/settings/logic/settings_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

/// Manages app settings such as dark/light theme via SharedPreferences.
class SettingsCubit extends Cubit<SettingsState> {
  SettingsCubit(this._prefsService) : super(const SettingsInitial());

  final PrefsService _prefsService;

  /// Loads saved theme preference on app start.
  Future<void> loadSettings() async {
    final isDarkMode = await _prefsService.isDarkMode();
    emit(SettingsLoaded(isDarkMode: isDarkMode));
  }

  /// Saves and applies dark or light theme.
  Future<void> setDarkMode(bool value) async {
    await _prefsService.setDarkMode(value);
    emit(SettingsLoaded(isDarkMode: value));
  }
}
