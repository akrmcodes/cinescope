import 'package:cinescope/core/services/prefs_service.dart';
import 'package:cinescope/cubits/theme_cubit/theme_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ThemeCubit extends Cubit<ThemeState> {
  ThemeCubit(this._prefsService) : super(const ThemeInitial());

  final PrefsService _prefsService;

  Future<void> loadTheme() async {
    final isDarkMode = await _prefsService.isDarkMode();
    emit(ThemeLoaded(isDarkMode: isDarkMode));
  }

  Future<void> setDarkMode(bool value) async {
    await _prefsService.setDarkMode(value);
    emit(ThemeLoaded(isDarkMode: value));
  }
}
