import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// ThemeModeNotifier is the CONTROLLER
/// 
/// Role: Manages business logic for theme state
/// - Holds the current theme mode (light/dark)
/// - Provides methods to change theme
/// - Notifies listeners when state changes
class ThemeModeNotifier extends Notifier<ThemeMode> {
  /// build() returns the initial state when provider is first accessed.
  @override
  ThemeMode build() {
    return ThemeMode.light;
  }

  /// toggle() switches between light and dark mode.
  /// 'state' is a property from Notifier class.
  /// Setting it notifies all listeners automatically.
  void toggle() {
    state = state == ThemeMode.light ? ThemeMode.dark : ThemeMode.light;
  }

  /// setTheme() allows setting a specific theme mode
  void setTheme(ThemeMode mode) {
    state = mode;
  }
}
