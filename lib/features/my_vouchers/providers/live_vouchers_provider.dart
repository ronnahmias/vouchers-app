import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../models/voucher.dart';
import '../controllers/live_vouchers_controller.dart';

/// liveVouchersProvider is the PROVIDER
/// 
/// Role: Exposes LiveVouchers controller to widget tree
/// - Provides access to live voucher list state
/// - Allows widgets to watch real-time voucher updates
/// - Manages controller lifecycle
/// 
/// NotifierProvider<ControllerClass, StateType>
final liveVouchersProvider = NotifierProvider<LiveVouchers, List<Voucher>>(
  () => LiveVouchers(),
);
