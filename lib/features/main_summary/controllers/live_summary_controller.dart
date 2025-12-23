import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/providers/realtime_provider.dart';
import '../../my_vouchers/providers/live_vouchers_provider.dart';

/// LiveSummary is the CONTROLLER
/// 
/// Role: Calculates summary data derived from WebSocket events
/// - Listens to real-time events
/// - Calculates total amount from active vouchers
/// - Updates state automatically on events
class LiveSummary extends Notifier<double> {
  @override
  double build() {
    double total = 0.0;
    
    // Listen to realtime events and calculate summary
    ref.listen(realtimeVouchersProvider, (previous, next) {
      next.whenData((event) {
        // Recalculate from liveVouchersController whenever any event happens
        final allVouchers = ref.read(liveVouchersProvider);
        state = allVouchers
            .where((v) => v.isActive)
            .fold(0.0, (sum, v) => sum + v.amount);
      });
    });
    
    return total;
  }
}
