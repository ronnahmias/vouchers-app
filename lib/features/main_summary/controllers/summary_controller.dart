import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../services/providers/voucher_service_provider.dart';

/// SummaryController is the CONTROLLER (Future-based)
/// 
/// Role: Manages summary/total amount with async operations
/// - Fetches vouchers and calculates total (Future-based)
/// - Handles loading/error/data states via AsyncValue
/// - Provides refresh functionality
class SummaryController extends AsyncNotifier<double> {
  /// build() is called once when provider is first accessed
  /// 
  /// It fetches data and returns the initial state.
  /// Must return Future<T> where T is the state type (double for total amount)
  @override
  Future<double> build() async {
    // Get the voucher service from another provider
    // ref.watch creates a dependency - if service changes, this rebuilds
    final service = ref.watch(voucherServiceProvider);

    // Fetch all vouchers
    final vouchers = await service.getAllVouchers();

    // Calculate total amount from all active vouchers
    final total = vouchers
        .where((v) => v.isActive)  // Only active vouchers
        .fold<double>(0.0, (sum, voucher) => sum + voucher.amount);

    return total;
  }

  /// refresh() allows manual refresh of data
  /// 
  /// Call from UI: ref.read(summaryControllerProvider.notifier).refresh()
  /// 
  /// This is the pattern for "pull to refresh" functionality
  Future<void> refresh() async {
    // Set state to loading
    state = const AsyncValue.loading();

    // Re-fetch data and update state
    // AsyncValue.guard() automatically catches errors and converts to AsyncError
    state = await AsyncValue.guard(() async {
      final service = ref.read(voucherServiceProvider);
      final vouchers = await service.getAllVouchers();
      return vouchers
          .where((v) => v.isActive)
          .fold<double>(0.0, (sum, voucher) => sum + voucher.amount);
    });
  }
}
