import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hive/hive.dart';
import 'them_state.dart';

class ThemeCubit extends Cubit<ThemeState> {
  static const String _themeBoxName = 'theme_box';
  static const String _themeModeKey = 'theme_mode';

  ThemeCubit() : super(const ThemeState(themeMode: ThemeMode.system)) {
    _loadTheme();
  }

  /// Load saved theme preference
  Future<void> _loadTheme() async {
    try {
      final box = await Hive.openBox(_themeBoxName);
      final savedTheme = box.get(_themeModeKey, defaultValue: 'system') as String;

      final themeMode = _stringToThemeMode(savedTheme);
      emit(ThemeState(themeMode: themeMode));
    } catch (e) {
      // Default to system theme if loading fails
      emit(const ThemeState(themeMode: ThemeMode.system));
    }
  }

  /// Toggle between light and dark theme
  Future<void> toggleTheme() async {
    final newThemeMode = state.themeMode == ThemeMode.light
        ? ThemeMode.dark
        : ThemeMode.light;

    await _saveTheme(newThemeMode);
    emit(ThemeState(themeMode: newThemeMode));
  }

  /// Set specific theme mode
  Future<void> setThemeMode(ThemeMode themeMode) async {
    await _saveTheme(themeMode);
    emit(ThemeState(themeMode: themeMode));
  }

  /// Save theme preference
  Future<void> _saveTheme(ThemeMode themeMode) async {
    try {
      final box = await Hive.openBox(_themeBoxName);
      await box.put(_themeModeKey, _themeModeToString(themeMode));
    } catch (e) {
      // Fail silently, theme will just not persist
    }
  }

  /// Convert ThemeMode to String for storage
  String _themeModeToString(ThemeMode mode) {
    switch (mode) {
      case ThemeMode.light:
        return 'light';
      case ThemeMode.dark:
        return 'dark';
      case ThemeMode.system:
        return 'system';
    }
  }

  /// Convert String to ThemeMode
  ThemeMode _stringToThemeMode(String mode) {
    switch (mode) {
      case 'light':
        return ThemeMode.light;
      case 'dark':
        return ThemeMode.dark;
      case 'system':
      default:
        return ThemeMode.system;
    }
  }
}