import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../controllers/summary_controller.dart';

/// summaryControllerProvider is the PROVIDER
/// 
/// Role: Exposes SummaryController to widget tree
/// - Provides access to async summary state (AsyncValue)
/// - Allows widgets to watch loading/error/data states
/// - Manages controller lifecycle
/// 
/// AsyncNotifierProvider<ControllerClass, StateType>
final summaryControllerProvider = AsyncNotifierProvider<SummaryController, double>(
  () => SummaryController(),
);
