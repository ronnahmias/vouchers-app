import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../services/websocket_service.dart';
import '../../services/providers/websocket_service_provider.dart';

/// RealtimeVouchers is the CONTROLLER
/// 
/// Role: Single bidirectional connection point for WebSocket
/// - Exposes stream of VoucherEvents from WebSocket
/// - Provides methods to send commands to backend
/// - Manages real-time communication
class RealtimeVouchers extends StreamNotifier<VoucherEvent> {
  @override
  Stream<VoucherEvent> build() {
    final service = ref.watch(websocketServiceProvider);
    return service.events;
  }
  
  // Methods for sending commands (bidirectional)
  void createVoucher({
    required String title,
    required double amount,
    required int discountPercent,
    required String description,
  }) {
    final service = ref.read(websocketServiceProvider);
    service.send(CreateVoucherCommand(
      title: title,
      amount: amount,
      discountPercent: discountPercent,
      description: description,
    ));
  }
  
  void updateVoucher(String id, Map<String, dynamic> updates) {
    final service = ref.read(websocketServiceProvider);
    service.send(UpdateVoucherCommand(id, updates));
  }
  
  void deleteVoucher(String id) {
    final service = ref.read(websocketServiceProvider);
    service.send(DeleteVoucherCommand(id));
  }
}
