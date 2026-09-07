import 'package:equatable/equatable.dart';

/// States for [SettingsCubit].
sealed class SettingsState extends Equatable {
  const SettingsState();

  @override
  List<Object?> get props => [];
}

/// Before settings are loaded from SharedPreferences.
class SettingsInitial extends SettingsState {
  const SettingsInitial();
}

/// Theme preference loaded.
class SettingsLoaded extends SettingsState {
  const SettingsLoaded({required this.isDarkMode});

  final bool isDarkMode;

  @override
  List<Object?> get props => [isDarkMode];
}
