import 'package:flutter/material.dart';
import '../../../models/voucher.dart';

/// VoucherCard is a reusable widget that displays a single voucher.
/// 
/// KEY CONCEPT: Reusable "dumb" widget
/// - Receives Voucher data as parameter
/// - Displays the data
/// - Calls callbacks for user actions
/// - Doesn't know about providers/controllers
/// 
/// This widget can be used ANYWHERE you need to display a voucher:
/// - In a list
/// - On a detail screen
/// - In a dialog
/// - In search results
/// 
/// Data flows IN via parameters, events flow OUT via callbacks
class VoucherCard extends StatelessWidget {
  /// The voucher to display
  final Voucher voucher;

  /// Callback when card is tapped (optional)
  final VoidCallback? onTap;

  /// Callback when delete icon is pressed (optional)
  final VoidCallback? onDelete;

  /// Callback when toggle active is pressed (optional)
  final VoidCallback? onToggleActive;

  const VoucherCard({
    super.key,
    required this.voucher,
    this.onTap,
    this.onDelete,
    this.onToggleActive,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Card(
      // Show visual feedback if not active
      color: voucher.isActive ? null : Colors.grey[200],
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header row: title and status badge
              Row(
                children: [
                  Expanded(
                    child: Text(
                      voucher.title,
                      style: theme.textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.bold,
                        decoration: voucher.isActive ? null : TextDecoration.lineThrough,
                      ),
                    ),
                  ),
                  // Active status badge
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: voucher.isActive ? Colors.green : Colors.grey,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      voucher.isActive ? 'Active' : 'Inactive',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 12),

              // Description (if exists)
              if (voucher.description != null) ...[
                Text(
                  voucher.description!,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: Colors.grey[600],
                  ),
                ),
                const SizedBox(height: 12),
              ],

              // Discount and Amount row
              Row(
                children: [
                  // Discount badge
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(
                      color: theme.colorScheme.primaryContainer,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          Icons.discount,
                          size: 16,
                          color: theme.colorScheme.onPrimaryContainer,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          '${voucher.discountPercent}% OFF',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: theme.colorScheme.onPrimaryContainer,
                          ),
                        ),
                      ],
                    ),
                  ),

                  const Spacer(),

                  // Amount
                  Text(
                    '\$${voucher.amount.toStringAsFixed(2)}',
                    style: theme.textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: theme.colorScheme.primary,
                    ),
                  ),
                ],
              ),

              // Action buttons row (if callbacks provided)
              if (onToggleActive != null || onDelete != null) ...[
                const SizedBox(height: 12),
                const Divider(),
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    if (onToggleActive != null)
                      TextButton.icon(
                        onPressed: onToggleActive,
                        icon: Icon(
                          voucher.isActive ? Icons.pause_circle_outline : Icons.play_circle_outline,
                        ),
                        label: Text(voucher.isActive ? 'Deactivate' : 'Activate'),
                      ),
                    if (onDelete != null)
                      TextButton.icon(
                        onPressed: onDelete,
                        icon: const Icon(Icons.delete_outline, color: Colors.red),
                        label: const Text('Delete', style: TextStyle(color: Colors.red)),
                      ),
                  ],
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
