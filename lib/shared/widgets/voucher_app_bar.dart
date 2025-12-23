import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/providers/theme_provider.dart';

/// VoucherAppBar is the main AppBar used across the app.
/// 
/// Features:
/// - App title
/// - Theme toggle switch (light/dark mode)
/// 
/// Uses ConsumerWidget to access theme provider for the toggle.
/// This makes it reusable - any screen can use this AppBar.
class VoucherAppBar extends ConsumerWidget implements PreferredSizeWidget {
  /// Optional custom title - defaults to 'Voucher App'
  final String? title;

  const VoucherAppBar({
    super.key,
    this.title,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Watch theme provider to show correct icon states
    final themeMode = ref.watch(themeModeNotifierProvider);
    final isDarkMode = themeMode == ThemeMode.dark;

    return AppBar(
      title: Text(title ?? 'Voucher App'),
      actions: [
        // Theme toggle with icons
        Row(
          children: [
            Icon(
              Icons.light_mode,
              color: isDarkMode ? Colors.grey : Colors.amber,
            ),
            Switch(
              value: isDarkMode,
              onChanged: (value) {
                // Toggle theme when switch is changed
                ref.read(themeModeNotifierProvider.notifier).toggle();
              },
            ),
            Icon(
              Icons.dark_mode,
              color: isDarkMode ? Colors.blue : Colors.grey,
            ),
            const SizedBox(width: 8),
          ],
        ),
      ],
    );
  }

  /// PreferredSizeWidget requirement
  /// Tells Flutter the height of this AppBar
  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
