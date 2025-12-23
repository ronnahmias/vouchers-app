/// Voucher represents a discount voucher in the system.
/// 
/// This is a simple data class (model) that holds voucher information.
/// It's immutable (all fields are final) - once created, values don't change.
/// 
/// Immutability benefits:
/// - Safer (no accidental modifications)
/// - Easier to debug (state doesn't change unexpectedly)
/// - Better for state management (Riverpod works best with immutable data)
class Voucher {
  /// Unique identifier for the voucher
  final String id;
  
  /// Voucher title/name (e.g., "Coffee Discount", "Pizza Deal")
  final String title;
  
  /// Discount percentage (e.g., 10 = 10% off)
  final int discountPercent;
  
  /// Voucher amount/value in currency (e.g., 50.00)
  final double amount;
  
  /// Optional description
  final String? description;
  
  /// Whether the voucher is currently active
  final bool isActive;

  /// Constructor - creates a new Voucher instance
  /// 
  /// 'const' allows compile-time constant creation (performance optimization)
  /// When values are known at compile time, Dart creates them once and reuses
  const Voucher({
    required this.id,
    required this.title,
    required this.discountPercent,
    required this.amount,
    this.description,
    this.isActive = true,  // Default to active
  });

  /// copyWith() creates a new Voucher with some fields changed
  /// 
  /// This is the standard pattern for "updating" immutable objects.
  /// Instead of modifying, we create a new object with changes.
  /// 
  /// Example:
  ///   final updated = voucher.copyWith(amount: 100.0);
  ///   // Original voucher unchanged, 'updated' has new amount
  Voucher copyWith({
    String? id,
    String? title,
    int? discountPercent,
    double? amount,
    String? description,
    bool? isActive,
  }) {
    return Voucher(
      id: id ?? this.id,
      title: title ?? this.title,
      discountPercent: discountPercent ?? this.discountPercent,
      amount: amount ?? this.amount,
      description: description ?? this.description,
      isActive: isActive ?? this.isActive,
    );
  }

  /// toJson() converts Voucher to Map (for saving to database/API)
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'discountPercent': discountPercent,
      'amount': amount,
      'description': description,
      'isActive': isActive,
    };
  }

  /// fromJson() creates Voucher from Map (for loading from database/API)
  /// 
  /// This is a factory constructor - doesn't use 'new', returns existing object
  factory Voucher.fromJson(Map<String, dynamic> json) {
    return Voucher(
      id: json['id'] as String,
      title: json['title'] as String,
      discountPercent: json['discountPercent'] as int,
      amount: (json['amount'] as num).toDouble(),
      description: json['description'] as String?,
      isActive: json['isActive'] as bool? ?? true,
    );
  }

  /// toString() for debugging - print(voucher) shows readable format
  @override
  String toString() {
    return 'Voucher(id: $id, title: $title, discount: $discountPercent%, amount: \$$amount)';
  }

  /// Equality comparison - two vouchers are equal if they have same id
  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is Voucher && other.id == id;
  }

  @override
  int get hashCode => id.hashCode;
}
