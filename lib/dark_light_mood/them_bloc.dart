import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:login_firebase/dark_light_mood/them_event.dart';
import 'package:login_firebase/dark_light_mood/them_state.dart';

class ThemeBloc extends Bloc<ThemeEvent, ThemeState> {
  ThemeBloc() : super(const ThemeInitial(isDarkMode: false)) {
    on<ToggleThemeEvent>(_onToggleTheme);
    on<SetThemeEvent>(_onSetTheme);
  }

  Future<void> _onToggleTheme(
    ToggleThemeEvent event,
    Emitter<ThemeState> emit,
  ) async {
    final currentIsDarkMode = state.isDarkMode;
    emit(ThemeChanged(isDarkMode: !currentIsDarkMode));
  }

  Future<void> _onSetTheme(
    SetThemeEvent event,
    Emitter<ThemeState> emit,
  ) async {
    emit(ThemeChanged(isDarkMode: event.isDarkMode));
  }

  bool get isDarkMode => state.isDarkMode;
}
