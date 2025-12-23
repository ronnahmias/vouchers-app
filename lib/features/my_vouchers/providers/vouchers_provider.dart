import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../models/voucher.dart';
import '../controllers/vouchers_controller.dart';

/// vouchersControllerProvider is the PROVIDER
/// 
/// Role: Exposes VouchersController to widget tree
/// - Provides access to async voucher list state (AsyncValue)
/// - Allows widgets to watch loading/error/data states
/// - Manages controller lifecycle
/// 
/// AsyncNotifierProvider<ControllerClass, StateType>
final vouchersControllerProvider = AsyncNotifierProvider<VouchersController, List<Voucher>>(
  () => VouchersController(),
);
