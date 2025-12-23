# Plan: Flutter Voucher App with MVVM & Riverpod Async/State

A Flutter learning project using Riverpod 3.0+ with code generation, implementing MVVM architecture (widgets/controllers/services), featuring async data fetching with proper loading/error states, theme switching, and two pages with mock async services designed for easy real-data migration.

## Steps

### 1. Setup Riverpod 3.0+ with code generation

Add `flutter_riverpod: ^3.0.0`, `riverpod_annotation`, `riverpod_generator`, and `build_runner` to [pubspec.yaml](pubspec.yaml), create folder structure: `lib/core/providers/`, `lib/shared/widgets/`, `lib/features/`, `lib/services/`, and `lib/models/`

### 2. Create model and mock async service

Build `lib/models/voucher.dart` with Voucher class (id, title, discount, amount fields), create abstract `VoucherService` in `lib/services/voucher_service.dart` with `Future<List<Voucher>>` methods, implement `MockVoucherService` using `Future.delayed()` to simulate network delay, expose via `@riverpod` provider

### 3. Build theme provider with NotifierProvider

Create `lib/core/providers/theme_provider.dart` using `@riverpod` with `Notifier<ThemeMode>` for sync state management, create `lib/core/theme/app_theme.dart` with light/dark ThemeData, wrap app in `ProviderScope` and `ConsumerWidget` in [lib/main.dart](lib/main.dart) to watch theme changes

### 4. Implement main_summary controller with AsyncNotifierProvider

Create `lib/features/main_summary/controllers/summary_controller.dart` using `@riverpod` with `AsyncNotifier<double>` to fetch and calculate total voucher amount from service, handle `AsyncValue` states (loading/error/data), build `lib/features/main_summary/widgets/summary_widget.dart` using `ConsumerWidget` with `.when()` to display loading/error/total

### 5. Implement my_vouchers controller and widgets

Create `lib/features/my_vouchers/controllers/vouchers_controller.dart` using `@riverpod` with `AsyncNotifier<List<Voucher>>`, build `lib/features/my_vouchers/widgets/voucher_list_widget.dart` as `ConsumerWidget` using `AsyncValue.when()` for loading/error/ListView, create `lib/features/my_vouchers/widgets/voucher_item_widget.dart` as StatelessWidget for individual cards

### 6. Build home page with mode switching

Create `lib/pages/home_page.dart` as `ConsumerStatefulWidget` with AppBar theme toggle switch, use local state (int `_currentIndex`) for tab switching between summary and vouchers views, combine feature widgets with proper error boundaries

## Further Considerations

### 1. Code generation setup

Run `dart run build_runner build` initially, then `dart run build_runner watch` during development? Include generated files (`*.g.dart`) in `.gitignore` or commit them?

### 2. Error simulation in mock

Should mock service occasionally throw errors (random or toggle) to demonstrate error state handling and teach error recovery patterns?

### 3. Explanation depth

Cover: `ConsumerWidget` vs `ConsumerStatefulWidget` vs `StatelessWidget`, how `@riverpod` annotation generates providers, `AsyncValue<T>` pattern matching, `ref.watch` vs `ref.read` vs `ref.listen`, when to use `const` constructors, and why `AsyncNotifier` over `FutureProvider`?

### 4. Additional providers

Should summary total be a separate computed provider that watches vouchers provider (using `ref.watch` for reactivity), or fetch independently? Recommend separate fetch for learning, then optimize with computed provider later.
