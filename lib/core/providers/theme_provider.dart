import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../controllers/theme_controller.dart';

/// themeModeNotifierProvider is the PROVIDER
/// 
/// Role: Exposes the ThemeModeNotifier controller to the widget tree
/// - Widgets use this to access theme state
/// - Creates and manages controller lifecycle
/// - Connects controller to Riverpod system
/// 
/// NotifierProvider<ControllerClass, StateType>
final themeModeNotifierProvider = NotifierProvider<ThemeModeNotifier, ThemeMode>(
  () => ThemeModeNotifier(),
);


