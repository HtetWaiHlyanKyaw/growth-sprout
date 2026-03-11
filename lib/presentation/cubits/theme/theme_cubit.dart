import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
part 'theme_state.dart';

class ThemeCubit extends Cubit<ThemeState> {
  ThemeCubit() : super(ThemeState(themeMode: ThemeMode.dark));

  void toggleTheme() {
    if (state.themeMode == ThemeMode.light) {
      emit(ThemeState(themeMode: ThemeMode.dark));
    } else {
      emit(ThemeState(themeMode: ThemeMode.light));
    }
  }

  void changeToDarkMode() {
    emit(ThemeState(themeMode: ThemeMode.dark));
  }

  void changeToLightMode() {
    emit(ThemeState(themeMode: ThemeMode.light));
  }

  bool isDarkMode() {
    if (state.themeMode == ThemeMode.dark) {
      return true;
    }
    return false;
  }
}
