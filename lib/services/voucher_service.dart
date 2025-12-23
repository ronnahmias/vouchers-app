import '../models/voucher.dart';

/// VoucherService is an abstract interface defining the contract
/// for voucher data operations.
/// 
/// Why abstract?
/// - Defines WHAT operations exist, not HOW they work
/// - Allows multiple implementations (Mock, API, Database)
/// - Easy to swap implementations without changing controllers
/// 
/// This is called "Dependency Inversion" - depend on abstractions, not concrete classes
abstract class VoucherService {
  /// Fetch all vouchers from the data source
  /// 
  /// Returns Future because it's async (simulates network/database delay)
  /// Could throw exceptions for error handling
  Future<List<Voucher>> getAllVouchers();

  /// Get a single voucher by ID
  Future<Voucher?> getVoucherById(String id);

  /// Add a new voucher
  Future<void> addVoucher(Voucher voucher);

  /// Update an existing voucher
  Future<void> updateVoucher(Voucher voucher);

  /// Delete a voucher by ID
  Future<void> deleteVoucher(String id);
}

/// MockVoucherService is a fake implementation for development/testing.
/// 
/// Uses in-memory list instead of real database.
/// Simulates network delay with Future.delayed()
/// 
/// Why mock data?
/// - Develop UI before backend is ready
/// - Fast iteration (no network calls)
/// - Predictable data for testing
/// - Easy to swap with real implementation later
class MockVoucherService implements VoucherService {
  /// In-memory storage (simulates database)
  /// Private - only this class can modify directly
  final List<Voucher> _vouchers = [
    const Voucher(
      id: '1',
      title: 'Coffee Voucher',
      discountPercent: 15,
      amount: 25.00,
      description: 'Get 15% off your favorite coffee',
      isActive: true,
    ),
    const Voucher(
      id: '2',
      title: 'Pizza Deal',
      discountPercent: 20,
      amount: 50.00,
      description: '20% off on all pizzas',
      isActive: true,
    ),
    const Voucher(
      id: '3',
      title: 'Book Store',
      discountPercent: 10,
      amount: 30.00,
      description: '10% discount on books',
      isActive: true,
    ),
    const Voucher(
      id: '4',
      title: 'Gym Membership',
      discountPercent: 25,
      amount: 100.00,
      description: '25% off annual membership',
      isActive: false,  // Example of inactive voucher
    ),
    const Voucher(
      id: '5',
      title: 'Restaurant Voucher',
      discountPercent: 30,
      amount: 75.00,
      description: '30% off dinner for two',
      isActive: true,
    ),
  ];

  @override
  Future<List<Voucher>> getAllVouchers() async {
    // Simulate network delay (500ms-1.5s random)
    await Future.delayed(
      Duration(milliseconds: 500 + (DateTime.now().millisecond % 1000)),
    );

    // Return a copy to prevent external modification
    return List.from(_vouchers);
  }

  @override
  Future<Voucher?> getVoucherById(String id) async {
    await Future.delayed(const Duration(milliseconds: 300));

    try {
      return _vouchers.firstWhere((v) => v.id == id);
    } catch (e) {
      return null;  // Not found
    }
  }

  @override
  Future<void> addVoucher(Voucher voucher) async {
    await Future.delayed(const Duration(milliseconds: 500));

    // Check if ID already exists
    if (_vouchers.any((v) => v.id == voucher.id)) {
      throw Exception('Voucher with ID ${voucher.id} already exists');
    }

    _vouchers.add(voucher);
  }

  @override
  Future<void> updateVoucher(Voucher voucher) async {
    await Future.delayed(const Duration(milliseconds: 500));

    final index = _vouchers.indexWhere((v) => v.id == voucher.id);
    if (index == -1) {
      throw Exception('Voucher with ID ${voucher.id} not found');
    }

    _vouchers[index] = voucher;
  }

  @override
  Future<void> deleteVoucher(String id) async {
    await Future.delayed(const Duration(milliseconds: 500));

    final initialLength = _vouchers.length;
    _vouchers.removeWhere((v) => v.id == id);
    if (_vouchers.length == initialLength) {
      throw Exception('Voucher with ID $id not found');
    }
  }
}
