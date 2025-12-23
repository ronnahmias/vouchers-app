# Data Flow: Backend → Widget (WebSocket Example)

This diagram shows how data flows from the backend WebSocket all the way to your widgets.

## Architecture Layers

```
┌─────────────────────────────────────────────────────────────────┐
│                          BACKEND (Mock)                          │
│                                                                   │
│  MockVoucherWebSocketService                                     │
│  • Simulates real-time events                                    │
│  • Sends: VoucherCreatedEvent, VoucherUpdatedEvent, etc.        │
│  • Receives: CreateVoucherCommand, UpdateVoucherCommand, etc.   │
└─────────────────────────────────────────────────────────────────┘
                              ↕ (bidirectional WebSocket)
┌─────────────────────────────────────────────────────────────────┐
│                     SERVICE LAYER (providers/)                   │
│                                                                   │
│  websocketServiceProvider (PROVIDER)                             │
│  • Exposes: VoucherWebSocketService                             │
│  • Role: Dependency injection                                    │
│  • Location: lib/services/providers/                            │
└─────────────────────────────────────────────────────────────────┘
                              ↓ (watches service)
┌─────────────────────────────────────────────────────────────────┐
│                  CORE CONTROLLERS (controllers/)                 │
│                                                                   │
│  RealtimeVouchers (CONTROLLER - StreamNotifier)                 │
│  • Role: Single bidirectional connection point                   │
│  • Exposes: Stream<VoucherEvent>                                │
│  • Methods: createVoucher(), updateVoucher(), deleteVoucher()   │
│  • Location: lib/core/controllers/realtime_controller.dart      │
│                                                                   │
│  realtimeVouchersProvider (PROVIDER)                             │
│  • Exposes: RealtimeVouchers controller                         │
│  • Location: lib/core/providers/realtime_provider.dart          │
└─────────────────────────────────────────────────────────────────┘
                              ↓ (listens to events)
┌─────────────────────────────────────────────────────────────────┐
│                 FEATURE CONTROLLERS (controllers/)               │
│                                                                   │
│  LiveVouchers (CONTROLLER - Notifier)                           │
│  • Role: Manages List<Voucher> state                            │
│  • Listens: realtimeVouchersProvider events                     │
│  • Updates: state when events arrive                             │
│  • Methods: addVoucher(), deleteVoucher(), toggleActive()       │
│  • Location: lib/features/my_vouchers/controllers/              │
│                                                                   │
│  liveVouchersProvider (PROVIDER)                                 │
│  • Exposes: LiveVouchers controller                             │
│  • Location: lib/features/my_vouchers/providers/                │
│                                                                   │
│  ┌────────────────────────────────────────────────┐            │
│  │  LiveSummary (CONTROLLER - Notifier)           │            │
│  │  • Role: Calculates total from vouchers        │            │
│  │  • Watches: liveVouchersProvider                │            │
│  │  • State: double (total amount)                 │            │
│  │  • Location: lib/features/main_summary/         │            │
│  │             controllers/                        │            │
│  │                                                  │            │
│  │  liveSummaryProvider (PROVIDER)                 │            │
│  │  • Exposes: LiveSummary controller              │            │
│  │  • Location: lib/features/main_summary/         │            │
│  │             providers/                          │            │
│  └────────────────────────────────────────────────┘            │
└─────────────────────────────────────────────────────────────────┘
                              ↓ (watches provider)
┌─────────────────────────────────────────────────────────────────┐
│                      PAGES (Smart Widgets)                       │
│                                                                   │
│  MyVouchersPage                                                  │
│  • Watches: liveVouchersProvider                                │
│  • Gets: List<Voucher>                                          │
│  • Calls: ref.read(liveVouchersProvider.notifier).deleteVoucher()│
│  • Location: lib/pages/my_vouchers_page.dart                    │
│                                                                   │
│  MainPage                                                        │
│  • Watches: liveSummaryProvider                                 │
│  • Gets: double (total amount)                                  │
│  • Location: lib/pages/main_page.dart                           │
└─────────────────────────────────────────────────────────────────┘
                              ↓ (passes data as params)
┌─────────────────────────────────────────────────────────────────┐
│                    WIDGETS (Dumb/Presentational)                 │
│                                                                   │
│  VoucherCard                                                     │
│  • Receives: Voucher voucher (via parameter)                    │
│  • Receives: VoidCallback onDelete (via parameter)              │
│  • No knowledge of providers!                                    │
│  • Location: lib/features/my_vouchers/widgets/                  │
│                                                                   │
│  SummaryCard                                                     │
│  • Receives: String value (via parameter)                       │
│  • No knowledge of providers!                                    │
│  • Location: lib/features/main_summary/widgets/                 │
└─────────────────────────────────────────────────────────────────┘
```

## Key Concepts

### 1. CONTROLLER vs PROVIDER

**CONTROLLER (Class):**
- Contains business logic
- Manages state
- Has methods to modify state
- Examples: `LiveVouchers`, `ThemeModeNotifier`, `RealtimeVouchers`
- Location: `lib/**/controllers/`

**PROVIDER (Variable):**
- Exposes controller to widgets
- Manages lifecycle
- Used with `ref.watch()` and `ref.read()`
- Examples: `liveVouchersProvider`, `themeModeNotifierProvider`
- Location: `lib/**/providers/`

### 2. Data Flow (Receiving from Backend)

```
Backend Event
  ↓
websocketService.events (Stream)
  ↓
RealtimeVouchers.build() (exposes stream)
  ↓
realtimeVouchersProvider (exposes controller)
  ↓
LiveVouchers listens via ref.listen()
  ↓
LiveVouchers updates state
  ↓
liveVouchersProvider (exposes state)
  ↓
MyVouchersPage watches via ref.watch()
  ↓
VoucherCard receives data via parameters
```

### 3. Command Flow (Sending to Backend)

```
Widget calls: onDelete()
  ↓
Page calls: ref.read(liveVouchersProvider.notifier).deleteVoucher(id)
  ↓
LiveVouchers.deleteVoucher() method
  ↓
Calls: ref.read(realtimeVouchersProvider.notifier).deleteVoucher(id)
  ↓
RealtimeVouchers.deleteVoucher() method
  ↓
Calls: websocketService.send(DeleteVoucherCommand(id))
  ↓
Backend receives command
```

## File Organization

```
lib/
├── core/
│   ├── controllers/
│   │   ├── theme_controller.dart          (ThemeModeNotifier)
│   │   └── realtime_controller.dart       (RealtimeVouchers)
│   └── providers/
│       ├── theme_provider.dart            (themeModeNotifierProvider)
│       └── realtime_provider.dart         (realtimeVouchersProvider)
│
├── services/
│   ├── websocket_service.dart             (MockVoucherWebSocketService)
│   └── providers/
│       └── websocket_service_provider.dart (websocketServiceProvider)
│
├── features/
│   ├── my_vouchers/
│   │   ├── controllers/
│   │   │   └── live_vouchers_controller.dart  (LiveVouchers)
│   │   ├── providers/
│   │   │   └── live_vouchers_provider.dart    (liveVouchersProvider)
│   │   └── widgets/
│   │       └── voucher_card.dart              (Dumb widget)
│   │
│   └── main_summary/
│       ├── controllers/
│       │   └── live_summary_controller.dart   (LiveSummary)
│       ├── providers/
│       │   └── live_summary_provider.dart     (liveSummaryProvider)
│       └── widgets/
│           └── summary_card.dart              (Dumb widget)
│
└── pages/
    ├── my_vouchers_page.dart                  (Smart widget)
    └── main_page.dart                         (Smart widget)
```

## Summary

- **Backend** = Mock WebSocket service
- **Service Provider** = Dependency injection
- **Core Controller** = Single connection point (RealtimeVouchers)
- **Feature Controllers** = Domain-specific state (LiveVouchers, LiveSummary)
- **Providers** = Expose controllers to widget tree
- **Pages** = Smart widgets that watch providers
- **Widgets** = Dumb components that receive data via parameters

**Data flows DOWN** through providers/controllers to widgets
**Commands flow UP** through provider.notifier methods to backend
