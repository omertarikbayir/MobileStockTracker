import 'package:flutter_test/flutter_test.dart';
import 'package:mobile_stock_tracker/models/product.dart';

void main() {
  group('Product Model Tests', () {
    test('Product toMap and fromMap works correctly', () {
      final product = Product(
        id: 1,
        name: 'Test',
        barcode: '123',
        quantity: 10,
        price: 99.9,
        minStockLevel: 5,
        lastUpdated: DateTime.now(),
      );
      final map = product.toMap();
      final restored = Product.fromMap(map);
      expect(restored.name, 'Test');
      expect(restored.quantity, 10);
    });
  });
}
