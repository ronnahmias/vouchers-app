import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../features/main_summary/providers/live_summary_provider.dart';
import '../features/main_summary/widgets/summary_card.dart';
import '../features/my_vouchers/providers/live_vouchers_provider.dart';

/// MainPage displays the summary/dashboard view using WebSocket.
/// 
/// DATA FLOW (WebSocket):
/// 1. WebSocketService connects and streams VoucherEvents
/// 2. RealtimeVouchersController (StreamNotifier) exposes event stream
/// 3. LiveSummaryController listens to events, calculates total amount
/// 4. Page watches LiveSummaryController (simple double, not AsyncValue)
/// 5. Page passes data to SummaryCard widget as parameters
/// 
/// This demonstrates the MVVM pattern with WebSocket:
/// - Model: Voucher (in models/)
/// - View: This page + SummaryCard widget
/// - ViewModel: LiveSummaryController (manages state and business logic)
class MainPage extends ConsumerWidget {
  const MainPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Watch the live summary controller
    // This returns double directly (not AsyncValue)
    final totalAmount = ref.watch(liveSummaryProvider);
    
    // Watch live vouchers to get counts
    final vouchers = ref.watch(liveVouchersProvider);
    final activeCount = vouchers.where((v) => v.isActive).length;

    return SingleChildScrollView(
      physics: const AlwaysScrollableScrollPhysics(),
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Header
          Text(
            'Dashboard',
            style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
          ),
          const SizedBox(height: 8),
          Text(
            'Real-time overview of your vouchers',
            style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                  color: Colors.grey,
                ),
          ),
          const SizedBox(height: 24),

          // Show data directly (no AsyncValue.when needed)
          Column(
            children: [
              // Reusable SummaryCard widget
              // It receives data as parameters - doesn't know about providers
              SummaryCard(
                title: 'Total Voucher Value',
                value: '\$${totalAmount.toStringAsFixed(2)}',
                icon: Icons.account_balance_wallet,
                color: Colors.green,
                subtitle: 'From $activeCount active voucher${activeCount == 1 ? '' : 's'}',
              ),
              
              const SizedBox(height: 16),
              
              // You can add more summary cards here
              // They're reusable - just pass different data!
              SummaryCard(
                title: 'Available Savings',
                value: '\$${(totalAmount * 0.15).toStringAsFixed(2)}',
                icon: Icons.savings,
                color: Colors.blue,
                subtitle: 'Estimated discount amount',
              ),

              const SizedBox(height: 24),

              // Info card
              const Card(
                child: Padding(
                  padding: EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Icon(Icons.info_outline, color: Colors.blue),
                          SizedBox(width: 8),
                          Text(
                            'Real-time Updates',
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 12),
                      Text('• Data updates automatically via WebSocket'),
                      Text('• Changes sync across all views instantly'),
                      Text('• Visit "My Vouchers" to manage vouchers'),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
