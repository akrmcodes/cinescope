import 'package:equatable/equatable.dart';

/// States for [ThemeCubit].
sealed class ThemeState extends Equatable {
  const ThemeState();

  @override
  List<Object?> get props => [];
}

/// Before theme preference is loaded from SharedPreferences.
class ThemeInitial extends ThemeState {
  const ThemeInitial();
}

/// Theme preference loaded.
class ThemeLoaded extends ThemeState {
  const ThemeLoaded({required this.isDarkMode});

  final bool isDarkMode;

  @override
  List<Object?> get props => [isDarkMode];
}
