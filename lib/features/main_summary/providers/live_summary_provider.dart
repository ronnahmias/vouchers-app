import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../controllers/live_summary_controller.dart';

/// liveSummaryProvider is the PROVIDER
/// 
/// Role: Exposes LiveSummary controller to widget tree
/// - Provides access to live summary state
/// - Allows widgets to watch real-time total calculations
/// - Manages controller lifecycle
/// 
/// NotifierProvider<ControllerClass, StateType>
final liveSummaryProvider = NotifierProvider<LiveSummary, double>(
  () => LiveSummary(),
);
