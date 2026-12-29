import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../core/utils/cache_helper.dart';

class SettingsState {
  final ThemeMode themeMode;
  final Locale locale;

  const SettingsState({required this.themeMode, required this.locale});

  bool get isDark => themeMode == ThemeMode.dark;

  SettingsState copyWith({ThemeMode? themeMode, Locale? locale}) =>
      SettingsState(
        themeMode: themeMode ?? this.themeMode,
        locale: locale ?? this.locale,
      );
}

/// Owns theme (light/dark) and language (ar/en), persisted locally.
class SettingsCubit extends Cubit<SettingsState> {
  SettingsCubit()
      : super(
          SettingsState(
            themeMode:
                CacheHelper.isDarkMode ? ThemeMode.dark : ThemeMode.light,
            locale: Locale(CacheHelper.languageCode),
          ),
        );

  Future<void> setDarkMode(bool dark) async {
    await CacheHelper.setDarkMode(dark);
    emit(state.copyWith(
      themeMode: dark ? ThemeMode.dark : ThemeMode.light,
    ));
  }

  Future<void> changeLanguage(String code) async {
    if (code == state.locale.languageCode) return;
    await CacheHelper.setLanguageCode(code);
    emit(state.copyWith(locale: Locale(code)));
  }
}
