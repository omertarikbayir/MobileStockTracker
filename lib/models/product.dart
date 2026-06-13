class Product {
  final int? id;
  final String name;
  final String barcode;
  final int quantity;
  final double price;
  final int minStockLevel;
  final DateTime lastUpdated;

  Product({
    this.id,
    required this.name,
    required this.barcode,
    required this.quantity,
    required this.price,
    required this.minStockLevel,
    required this.lastUpdated,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'barcode': barcode,
      'quantity': quantity,
      'price': price,
      'minStockLevel': minStockLevel,
      'lastUpdated': lastUpdated.toIso8601String(),
    };
  }

  factory Product.fromMap(Map<String, dynamic> map) {
    return Product(
      id: map['id'] as int?,
      name: map['name'] as String,
      barcode: map['barcode'] as String,
      quantity: map['quantity'] as int,
      price: map['price'] as double,
      minStockLevel: map['minStockLevel'] as int,
      lastUpdated: DateTime.parse(map['lastUpdated'] as String),
    );
  }

  Product copyWith({int? quantity}) {
    return Product(
      id: id,
      name: name,
      barcode: barcode,
      quantity: quantity ?? this.quantity,
      price: price,
      minStockLevel: minStockLevel,
      lastUpdated: DateTime.now(),
    );
  }
}
