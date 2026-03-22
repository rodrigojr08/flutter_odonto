import 'package:flutter/material.dart';
import 'dart:ui' as ui;

/// A service that stores and retrieves user settings.
///
/// By default, this class does not persist user settings. If you'd like to
/// persist the user settings locally, use the shared_preferences package. If
/// you'd like to store settings on a web server, use the http package.
class SettingsService {
  static ThemeMode? _themeModeMemory;
  static Locale? _localeMemory;

  /// Loads the User's preferred ThemeMode from local or remote storage.
  Future<ThemeMode> themeMode() async {
    return _themeModeMemory ?? ThemeMode.light;
  }

  /// Persists the user's preferred ThemeMode to local or remote storage.
  Future<void> updateThemeMode(ThemeMode theme) async {
    _themeModeMemory = theme;
  }

  Future<Locale> locale() async {
    if (_isSupported(_localeMemory?.languageCode)) {
      return _localeMemory!;
    }

    final deviceLocale = ui.PlatformDispatcher.instance.locale.languageCode;
    if (_isSupported(deviceLocale)) {
      return Locale(deviceLocale);
    }

    return const Locale('pt');
  }

  Future<void> updateLocale(Locale locale) async {
    _localeMemory = locale;
  }

  bool _isSupported(String? languageCode) {
    return languageCode == 'pt' || languageCode == 'en' || languageCode == 'es';
  }
}
