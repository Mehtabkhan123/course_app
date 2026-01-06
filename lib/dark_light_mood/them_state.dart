abstract class ThemeState {
  final bool isDarkMode;

  const ThemeState({required this.isDarkMode});
}

class ThemeInitial extends ThemeState {
  const ThemeInitial({required bool isDarkMode})
    : super(isDarkMode: isDarkMode);
}

class ThemeChanged extends ThemeState {
  const ThemeChanged({required bool isDarkMode})
    : super(isDarkMode: isDarkMode);
}
