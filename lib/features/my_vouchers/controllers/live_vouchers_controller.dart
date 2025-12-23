import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../models/voucher.dart';
import '../../../core/providers/realtime_provider.dart';
import '../../../services/websocket_service.dart';

/// LiveVouchers is the CONTROLLER
/// 
/// Role: Manages local voucher list state derived from WebSocket events
/// - Listens to real-time events from RealtimeVouchers
/// - Maintains synchronized List<Voucher> state
/// - Provides methods to trigger commands
class LiveVouchers extends Notifier<List<Voucher>> {
  @override
  List<Voucher> build() {
    // Start with empty list
    final vouchers = <Voucher>[];
    
    // Listen to realtime events and update local state
    ref.listen(realtimeVouchersProvider, (previous, next) {
      next.whenData((event) {
        switch (event) {
          case VouchersInitialLoadEvent(:final vouchers):
            state = vouchers;
            
          case VoucherCreatedEvent(:final voucher):
            state = [...state, voucher];
            
          case VoucherUpdatedEvent(:final voucher):
            state = [
              for (final v in state)
                if (v.id == voucher.id) voucher else v
            ];
            
          case VoucherDeletedEvent(:final voucherId):
            state = state.where((v) => v.id != voucherId).toList();
        }
      });
    });
    
    return vouchers;
  }
  
  // Expose commands through controller (MVVM pattern)
  void addVoucher({
    required String title,
    required double amount,
    required int discountPercent,
    required String description,
  }) {
    ref.read(realtimeVouchersProvider.notifier).createVoucher(
      title: title,
      amount: amount,
      discountPercent: discountPercent,
      description: description,
    );
  }
  
  void updateVoucher(String id, Map<String, dynamic> updates) {
    ref.read(realtimeVouchersProvider.notifier).updateVoucher(id, updates);
  }
  
  void deleteVoucher(String id) {
    ref.read(realtimeVouchersProvider.notifier).deleteVoucher(id);
  }
  
  void toggleActive(String id) {
    final voucher = state.firstWhere((v) => v.id == id);
    updateVoucher(id, {'isActive': !voucher.isActive});
  }
}
