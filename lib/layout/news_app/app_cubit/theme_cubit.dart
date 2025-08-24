import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_app/shared/components/constants.dart';
import 'package:news_app/shared/network/local/cache_helper/cache_helper.dart';

import 'app_states.dart';

/// Cubit for managing application theme and settings
class ThemeCubit extends Cubit<AppStates> {
  ThemeCubit() : super(AppInitialState());

  /// Get the ThemeCubit instance from the BuildContext
  static ThemeCubit get(context) => BlocProvider.of(context);

  /// Current theme mode state (dark or light)
  bool isDark = false;

  /// Toggle or set the app theme
  /// 
  /// [fromShared] - Optional boolean to set the theme directly from shared preferences
  void toggleTheme({bool? fromShared}) {
    if (fromShared != null) {
      // Set theme directly from shared preferences
      isDark = fromShared;
      emit(AppChangeThemeState());
    } else {
      // Toggle current theme
      isDark = !isDark;
      // Save theme preference
      CacheHelper.putBoolean(key: DARK_MODE_KEY, value: isDark).then((_) {
        emit(AppChangeThemeState());
      });
    }
  }

  /// Get the current theme mode
  ThemeMode get themeMode => isDark ? ThemeMode.dark : ThemeMode.light;

  /// Get the appropriate icon for the theme toggle button
  IconData get themeIcon => isDark ? Icons.light_mode : Icons.dark_mode;

  /// Get the theme toggle tooltip text
  String get themeTooltip => isDark ? 'Switch to Light Mode' : 'Switch to Dark Mode';
}

