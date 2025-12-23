import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../features/my_vouchers/providers/live_vouchers_provider.dart';
import '../features/my_vouchers/widgets/voucher_card.dart';

/// MyVouchersPage displays the list of all vouchers using WebSocket.
/// 
/// DATA FLOW (WebSocket):
/// 1. WebSocketService connects and streams VoucherEvents
/// 2. RealtimeVouchersController (StreamNotifier) exposes event stream
/// 3. LiveVouchersController listens to events, maintains List<Voucher> state
/// 4. Page watches LiveVouchersController (simple List<Voucher>, not AsyncValue)
/// 5. Page passes INDIVIDUAL vouchers to VoucherCard widgets
/// 
/// This shows how to:
/// - Display real-time data from WebSocket
/// - Handle events (created, updated, deleted)
/// - Send commands through controller methods
/// - Communicate back to backend via WebSocket
class MyVouchersPage extends ConsumerWidget {
  const MyVouchersPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Watch the live vouchers controller
    // This returns List<Voucher> directly (not AsyncValue)
    final vouchers = ref.watch(liveVouchersProvider);

    // Show list of vouchers
    if (vouchers.isEmpty) {
      // Empty state (could be initial loading or truly empty)
      return const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircularProgressIndicator(),
            SizedBox(height: 16),
            Text('Connecting to live updates...'),
          ],
        ),
      );
    }

    // List of vouchers
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: vouchers.length + 1, // +1 for header
      itemBuilder: (context, index) {
        // Header
        if (index == 0) {
          return Padding(
            padding: const EdgeInsets.only(bottom: 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                      Text(
                        'My Vouchers',
                        style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                              fontWeight: FontWeight.bold,
                            ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        '${vouchers.length} voucher${vouchers.length == 1 ? '' : 's'} available',
                        style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                              color: Colors.grey,
                            ),
                      ),
                    ],
                  ),
                );
              }

              // Voucher card
              // KEY: Pass individual voucher data DOWN to widget
              // Widget doesn't know about providers - just displays what it receives
              final voucher = vouchers[index - 1];

              return VoucherCard(
                // Data flows IN via parameters
                voucher: voucher,

                // Events flow OUT via callbacks
                onTap: () {
                  // Could navigate to detail page
                  _showVoucherDetails(context, voucher.title);
                },

                onToggleActive: () {
                  // Call controller method to send update command via WebSocket
                  ref.read(liveVouchersProvider.notifier).toggleActive(voucher.id);
                },

                onDelete: () {
                  // Show confirmation dialog
                  _confirmDelete(
                    context,
                    voucher.title,
                    () => ref.read(liveVouchersProvider.notifier).deleteVoucher(voucher.id),
                  );
                },
              );
            },
          );
  }

  /// Helper: Show voucher details
  void _showVoucherDetails(BuildContext context, String title) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Tapped: $title')),
    );
  }

  /// Helper: Confirm delete action
  void _confirmDelete(BuildContext context, String title, VoidCallback onConfirm) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete Voucher'),
        content: Text('Are you sure you want to delete "$title"?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              onConfirm();
            },
            style: TextButton.styleFrom(foregroundColor: Colors.red),
            child: const Text('Delete'),
          ),
        ],
      ),
    );
  }
}
