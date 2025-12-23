import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../services/websocket_service.dart';
import '../controllers/realtime_controller.dart';

/// realtimeVouchersProvider is the PROVIDER
/// 
/// Role: Exposes RealtimeVouchers controller to widget tree
/// - Provides access to WebSocket event stream
/// - Allows widgets to watch real-time events
/// - Manages controller lifecycle
/// 
/// StreamNotifierProvider<ControllerClass, StreamType>
final realtimeVouchersProvider = StreamNotifierProvider<RealtimeVouchers, VoucherEvent>(
  () => RealtimeVouchers(),
);
