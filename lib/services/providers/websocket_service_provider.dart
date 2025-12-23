import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../websocket_service.dart';

/// Provider for VoucherWebSocketService
/// Automatically connects on creation and disconnects when disposed
final websocketServiceProvider = Provider<VoucherWebSocketService>((ref) {
  final service = MockVoucherWebSocketService();
  service.connect();
  
  // Auto-disconnect when provider is disposed
  ref.onDispose(() {
    service.disconnect();
  });
  
  return service;
});
