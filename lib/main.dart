import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'core/theme/app_theme.dart';
import 'core/providers/theme_provider.dart';
import 'pages/main_page.dart';
import 'pages/my_vouchers_page.dart';
import 'shared/widgets/voucher_app_bar.dart';

/// The entry point of the Flutter application.
/// 
/// main() is the first function that runs when the app starts.
/// We wrap our app in ProviderScope, which is required for Riverpod.
void main() {
  runApp(
    // ProviderScope is the root of Riverpod's provider tree.
    // ALL Riverpod providers must be descendants of ProviderScope.
    // It stores the state of all providers in the app.
    const ProviderScope(
      child: MyApp(),
    ),
  );
}

/// MyApp is the root widget of our application.
/// 
/// We use ConsumerWidget instead of StatelessWidget because we need to
/// "consume" (read/watch) Riverpod providers.
/// 
/// ConsumerWidget vs StatelessWidget:
/// - StatelessWidget: Basic widget that doesn't change (immutable)
/// - ConsumerWidget: StatelessWidget + ability to watch Riverpod providers
/// - When provider state changes, ConsumerWidget automatically rebuilds
class MyApp extends ConsumerWidget {
  const MyApp({super.key});

  /// build() method is called when the widget needs to be rendered.
  /// 
  /// Parameters:
  /// - BuildContext: Contains info about widget's location in the tree
  /// - WidgetRef: Riverpod's way to interact with providers
  ///   - ref.watch(): Listen to provider changes and rebuild when they change
  ///   - ref.read(): Read provider value once without listening
  ///   - ref.listen(): React to provider changes without rebuilding
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Watch the theme provider. When theme changes (via toggle()),
    // this widget rebuilds with the new theme.
    final themeMode = ref.watch(themeModeNotifierProvider);

    return MaterialApp(
      title: 'Voucher App',
      debugShowCheckedModeBanner: false,
      
      // Apply themes from AppTheme class
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      
      // themeMode determines which theme to use
      themeMode: themeMode,
      
      // Entry point with navigation
      home: const AppShell(),
    );
  }
}

/// AppShell is the navigation shell of the app.
/// 
/// It handles:
/// - AppBar with theme toggle
/// - Bottom navigation between pages
/// - Page routing
/// 
/// Uses ConsumerStatefulWidget for:
/// - Local state (page navigation)
/// - Provider access (theme toggle)
class AppShell extends ConsumerStatefulWidget {
  const AppShell({super.key});

  @override
  ConsumerState<AppShell> createState() => _AppShellState();
}

class _AppShellState extends ConsumerState<AppShell> {
  // Local state: which page is currently selected
  // 0 = MainPage, 1 = MyVouchersPage
  int _selectedIndex = 0;

  // List of pages - each page is independent and composes feature widgets
  static const List<Widget> _pages = [
    MainPage(),
    MyVouchersPage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Reusable AppBar with theme toggle
      appBar: const VoucherAppBar(),

      // Display selected page using IndexedStack
      // IndexedStack keeps all pages in memory and preserves their state
      body: IndexedStack(
        index: _selectedIndex,
        children: _pages,
      ),

      // Bottom navigation
      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedIndex,
        onDestinationSelected: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.dashboard),
            label: 'Main',
          ),
          NavigationDestination(
            icon: Icon(Icons.card_giftcard),
            label: 'My Vouchers',
          ),
        ],
      ),
    );
  }
}
