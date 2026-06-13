import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';
import '../models/product.dart';

class PdfService {
  static Future<void> generateStockReport(List<Product> products) async {
    final pdf = pw.Document();
    pdf.addPage(
      pw.Page(
        build: (context) => pw.Column(
          children: [
            pw.Text('Stok Raporu', style: const pw.TextStyle(fontSize: 24)),
            pw.SizedBox(height: 20),
            pw.Table.fromTextArray(
              headers: ['Ürün', 'Barkod', 'Adet', 'Fiyat'],
              data: products.map((p) => [p.name, p.barcode, p.quantity.toString(), p.price.toString()]).toList(),
            ),
          ],
        ),
      ),
    );
    await Printing.sharePdf(bytes: await pdf.save(), filename: 'stok_raporu.pdf');
  }
}
