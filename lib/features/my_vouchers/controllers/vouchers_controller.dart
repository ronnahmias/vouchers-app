import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../models/voucher.dart';
import '../../../services/providers/voucher_service_provider.dart';

/// VouchersController is the CONTROLLER (Future-based)
/// 
/// Role: Manages voucher list with async operations
/// - Fetches vouchers from service (Future-based)
/// - Handles loading/error/data states via AsyncValue
/// - Provides CRUD methods
class VouchersController extends AsyncNotifier<List<Voucher>> {
  /// build() fetches and returns the initial voucher list
  @override
  Future<List<Voucher>> build() async {
    final service = ref.watch(voucherServiceProvider);
    return await service.getAllVouchers();
  }

  /// refresh() reloads the voucher list
  /// 
  /// Use case: Pull-to-refresh in the UI
  Future<void> refresh() async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() async {
      final service = ref.read(voucherServiceProvider);
      return await service.getAllVouchers();
    });
  }

  /// addVoucher() adds a new voucher and refreshes the list
  ///
  /// This demonstrates how to modify data and update state
  Future<void> addVoucher(Voucher voucher) async {
    final service = ref.read(voucherServiceProvider);

    try {
      await service.addVoucher(voucher);
      // Refresh list to show new voucher
      await refresh();
    } catch (e) {
      // Handle error - could show snackbar in UI
      state = AsyncValue.error(e, StackTrace.current);
    }
  }

  /// deleteVoucher() removes a voucher and refreshes
  Future<void> deleteVoucher(String id) async {
    final service = ref.read(voucherServiceProvider);

    try {
      await service.deleteVoucher(id);
      await refresh();
    } catch (e) {
      state = AsyncValue.error(e, StackTrace.current);
    }
  }

  /// toggleActive() toggles a voucher's active state
  /// 
  /// This shows how to update a single item in the list
  Future<void> toggleActive(String id) async {
    final service = ref.read(voucherServiceProvider);

    // Get current voucher
    final voucher = await service.getVoucherById(id);
    if (voucher == null) return;

    // Update with toggled state
    final updated = voucher.copyWith(isActive: !voucher.isActive);

    try {
      await service.updateVoucher(updated);
      await refresh();
    } catch (e) {
      state = AsyncValue.error(e, StackTrace.current);
    }
  }
}
