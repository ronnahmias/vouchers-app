import 'package:flutter/material.dart';

/// SummaryCard is a reusable widget that displays a summary statistic.
/// 
/// KEY CONCEPT: This widget is "dumb" - it doesn't know about providers or data fetching.
/// It ONLY knows how to display the data it receives as parameters.
/// 
/// Benefits:
/// - Reusable (can show any stat, not just voucher total)
/// - Testable (easy to test with different values)
/// - No dependencies (works without Riverpod, services, etc.)
/// - Single responsibility (just displays, doesn't fetch)
/// 
/// This is called a "Presentational Widget" or "Dumb Widget"
class SummaryCard extends StatelessWidget {
  /// The title to display (e.g., "Total Amount")
  final String title;

  /// The value to display (e.g., "250.00")
  final String value;

  /// Optional icon
  final IconData? icon;

  /// Optional color for the icon/accent
  final Color? color;

  /// Optional subtitle
  final String? subtitle;

  const SummaryCard({
    super.key,
    required this.title,
    required this.value,
    this.icon,
    this.color,
    this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final accentColor = color ?? theme.colorScheme.primary;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Icon and title row
            Row(
              children: [
                if (icon != null) ...[
                  Icon(icon, color: accentColor, size: 32),
                  const SizedBox(width: 12),
                ],
                Expanded(
                  child: Text(
                    title,
                    style: theme.textTheme.titleMedium?.copyWith(
                      color: Colors.grey[600],
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            
            // Value (the main display)
            Text(
              value,
              style: theme.textTheme.headlineLarge?.copyWith(
                fontWeight: FontWeight.bold,
                color: accentColor,
              ),
            ),

            // Optional subtitle
            if (subtitle != null) ...[
              const SizedBox(height: 8),
              Text(
                subtitle!,
                style: theme.textTheme.bodySmall?.copyWith(
                  color: Colors.grey[600],
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
