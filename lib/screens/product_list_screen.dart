import 'package:flutter/material.dart';
import '../services/database_service.dart';
import '../services/pdf_service.dart';
import '../services/notification_service.dart';
import '../services/api_service.dart';
import '../models/product.dart';
import 'barcode_scanner_screen.dart';

class ProductListScreen extends StatefulWidget {
  const ProductListScreen({super.key});

  @override
  State<ProductListScreen> createState() => _ProductListScreenState();
}

class _ProductListScreenState extends State<ProductListScreen> {
  List<Product> products = [];
  final db = DatabaseService();

  @override
  void initState() {
    super.initState();
    _loadProducts();
  }

  Future<void> _loadProducts() async {
    products = await db.getAllProducts();
    for (final p in products) {
      if (p.quantity <= p.minStockLevel) {
        await NotificationService.showLowStockAlert(p.name);
      }
    }
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Stok Listesi'),
        actions: [
          IconButton(
            icon: const Icon(Icons.sync),
            onPressed: () async {
              final success = await ApiService().syncProducts(products);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text(success ? 'Senkronize edildi' : 'Çevrimdışı, daha sonra denenecek')),
              );
            },
          ),
          IconButton(
            icon: const Icon(Icons.picture_as_pdf),
            onPressed: () => PdfService.generateStockReport(products),
          ),
        ],
      ),
      body: ListView.builder(
        itemCount: products.length,
        itemBuilder: (context, index) {
          final p = products[index];
            return ListTile(
            title: Text(p.name, style: const TextStyle(fontWeight: FontWeight.bold)),
            subtitle: Text('Barkod: ${p.barcode} | Adet: ${p.quantity}'),
            trailing: Text('${p.price} TL', style: TextStyle(color: p.quantity <= p.minStockLevel ? Colors.red : Colors.green)),
            onTap: () => _showEditDialog(p),
          );
        },
      ),
      floatingActionButton: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          FloatingActionButton(
            heroTag: 'scan',
            onPressed: _scanBarcode,
            child: const Icon(Icons.qr_code_scanner),
          ),
          const SizedBox(height: 16),
          FloatingActionButton(
            heroTag: 'add',
            onPressed: () => _showAddDialog(),
            child: const Icon(Icons.add),
          ),
        ],
      ),
    );
  }

  void _showAddDialog() {
    _showProductForm(null);
  }

  void _showEditDialog(Product product) {
    _showProductForm(product);
  }

  void _showProductForm(Product? product) {
    final nameCtrl = TextEditingController(text: product?.name);
    final barcodeCtrl = TextEditingController(text: product?.barcode);
    final qtyCtrl = TextEditingController(text: product?.quantity.toString());
    final priceCtrl = TextEditingController(text: product?.price.toString());
    final minCtrl = TextEditingController(text: product?.minStockLevel.toString());

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: Text(product == null ? 'Yeni Ürün Ekle' : 'Ürünü Düzenle'),
        content: SingleChildScrollView(
          child: Column(
            children: [
              TextField(controller: nameCtrl, decoration: const InputDecoration(labelText: 'Ürün Adı')),
              TextField(controller: barcodeCtrl, decoration: const InputDecoration(labelText: 'Barkod')),
              TextField(controller: qtyCtrl, keyboardType: TextInputType.number, decoration: const InputDecoration(labelText: 'Adet')),
              TextField(controller: priceCtrl, keyboardType: TextInputType.number, decoration: const InputDecoration(labelText: 'Fiyat')),
              TextField(controller: minCtrl, keyboardType: TextInputType.number, decoration: const InputDecoration(labelText: 'Min Stok Seviyesi')),
            ],
          ),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('İptal')),
          ElevatedButton(
            onPressed: () async {
              final newProduct = Product(
                id: product?.id,
                name: nameCtrl.text,
                barcode: barcodeCtrl.text,
                quantity: int.parse(qtyCtrl.text),
                price: double.parse(priceCtrl.text),
                minStockLevel: int.parse(minCtrl.text),
                lastUpdated: DateTime.now(),
              );
              if (product == null) {
                await db.insertProduct(newProduct);
              } else {
                await db.updateQuantity(newProduct.id!, newProduct.quantity);
              }
              Navigator.pop(context);
              _loadProducts();
            },
            child: const Text('Kaydet'),
          ),
        ],
      ),
    );
  }

  Future<void> _scanBarcode() async {
    final barcode = await Navigator.push<String>(
      context,
      MaterialPageRoute(builder: (_) => const BarcodeScannerScreen()),
    );
    if (barcode != null) {
      final existing = products.firstWhere((p) => p.barcode == barcode, orElse: () => Product(id: null, name: '', barcode: barcode, quantity: 0, price: 0, minStockLevel: 5, lastUpdated: DateTime.now()));
      _showProductForm(existing.id != null ? existing : null);
    }
  }
}
