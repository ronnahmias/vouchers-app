import 'dart:async';
import '../models/voucher.dart';

// Events received from backend
sealed class VoucherEvent {}

class VoucherCreatedEvent extends VoucherEvent {
  final Voucher voucher;
  VoucherCreatedEvent(this.voucher);
}

class VoucherUpdatedEvent extends VoucherEvent {
  final Voucher voucher;
  VoucherUpdatedEvent(this.voucher);
}

class VoucherDeletedEvent extends VoucherEvent {
  final String voucherId;
  VoucherDeletedEvent(this.voucherId);
}

class VouchersInitialLoadEvent extends VoucherEvent {
  final List<Voucher> vouchers;
  VouchersInitialLoadEvent(this.vouchers);
}

// Commands to send to backend
sealed class VoucherCommand {}

class CreateVoucherCommand extends VoucherCommand {
  final String title;
  final double amount;
  final int discountPercent;
  final String description;
  CreateVoucherCommand({
    required this.title,
    required this.amount,
    required this.discountPercent,
    required this.description,
  });
}

class UpdateVoucherCommand extends VoucherCommand {
  final String id;
  final Map<String, dynamic> updates;
  UpdateVoucherCommand(this.id, this.updates);
}

class DeleteVoucherCommand extends VoucherCommand {
  final String id;
  DeleteVoucherCommand(this.id);
}

abstract class VoucherWebSocketService {
  Stream<VoucherEvent> get events;
  void send(VoucherCommand command);
  void connect();
  void disconnect();
}

class MockVoucherWebSocketService implements VoucherWebSocketService {
  final _eventController = StreamController<VoucherEvent>.broadcast();
  Timer? _timer;
  final List<Voucher> _vouchers = [];
  int _nextId = 6;

  @override
  Stream<VoucherEvent> get events => _eventController.stream;

  @override
  void connect() {
    // Send initial data after short delay (simulating connection)
    Future.delayed(const Duration(milliseconds: 500), () {
      _vouchers.addAll([
        Voucher(
          id: '1',
          title: '20% Off Electronics',
          amount: 50.0,
          discountPercent: 20,
          description: 'Get 20% off on all electronics',
          isActive: true,
        ),
        Voucher(
          id: '2',
          title: 'Buy 1 Get 1 Free',
          amount: 30.0,
          discountPercent: 50,
          description: 'Buy one item and get another free',
          isActive: true,
        ),
        Voucher(
          id: '3',
          title: 'Summer Sale',
          amount: 100.0,
          discountPercent: 15,
          description: 'Special summer discount',
          isActive: false,
        ),
        Voucher(
          id: '4',
          title: 'First Order Discount',
          amount: 25.0,
          discountPercent: 10,
          description: 'Discount for first-time customers',
          isActive: true,
        ),
        Voucher(
          id: '5',
          title: 'Loyalty Reward',
          amount: 75.0,
          discountPercent: 25,
          description: 'Thank you for being a loyal customer',
          isActive: true,
        ),
      ]);

      _eventController.add(VouchersInitialLoadEvent(List.from(_vouchers)));
    });

    // Simulate random updates every 10 seconds
    _timer = Timer.periodic(const Duration(seconds: 10), (_) {
      if (_vouchers.isNotEmpty) {
        final randomVoucher = _vouchers[DateTime.now().millisecond % _vouchers.length];
        final updated = randomVoucher.copyWith(
          amount: randomVoucher.amount + 5.0,
        );
        
        final index = _vouchers.indexWhere((v) => v.id == updated.id);
        if (index != -1) {
          _vouchers[index] = updated;
          _eventController.add(VoucherUpdatedEvent(updated));
        }
      }
    });
  }

  @override
  void send(VoucherCommand command) {
    // Simulate network delay
    Future.delayed(const Duration(milliseconds: 300), () {
      switch (command) {
        case CreateVoucherCommand():
          final newVoucher = Voucher(
            id: '${_nextId++}',
            title: command.title,
            amount: command.amount,
            discountPercent: command.discountPercent,
            description: command.description,
            isActive: true,
          );
          _vouchers.add(newVoucher);
          _eventController.add(VoucherCreatedEvent(newVoucher));

        case UpdateVoucherCommand():
          final index = _vouchers.indexWhere((v) => v.id == command.id);
          if (index != -1) {
            final voucher = _vouchers[index];
            final updated = voucher.copyWith(
              title: command.updates['title'] as String? ?? voucher.title,
              amount: command.updates['amount'] as double? ?? voucher.amount,
              discountPercent: command.updates['discountPercent'] as int? ?? voucher.discountPercent,
              description: command.updates['description'] as String? ?? voucher.description,
              isActive: command.updates['isActive'] as bool? ?? voucher.isActive,
            );
            _vouchers[index] = updated;
            _eventController.add(VoucherUpdatedEvent(updated));
          }

        case DeleteVoucherCommand():
          final removed = _vouchers.where((v) => v.id == command.id).firstOrNull;
          if (removed != null) {
            _vouchers.removeWhere((v) => v.id == command.id);
            _eventController.add(VoucherDeletedEvent(command.id));
          }
      }
    });
  }

  @override
  void disconnect() {
    _timer?.cancel();
    _eventController.close();
  }
}
