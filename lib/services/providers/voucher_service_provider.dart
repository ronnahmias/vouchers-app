import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../voucher_service.dart';

/// Provider for VoucherService
/// 
/// This provider gives the entire app access to the voucher service.
/// Controllers will use this to fetch data.
/// 
/// Why a provider?
/// - Single instance across the app (singleton pattern)
/// - Easy to swap implementations (Mock → Real API)
/// - Can be overridden in tests
/// 
/// Provider (not AsyncNotifierProvider) because the service 
/// itself isn't async - its methods are
final voucherServiceProvider = Provider<VoucherService>((ref) {
  // Return mock implementation
  // Later, you can switch to:
  // return ApiVoucherService();
  // return DatabaseVoucherService();
  // without changing any controller code!
  return MockVoucherService();
});
