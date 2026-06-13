import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('Basic app title test', (tester) async {
    await tester.pumpWidget(MaterialApp(home: Scaffold(appBar: AppBar(title: const Text('Stok Listesi')))));
    expect(find.text('Stok Listesi'), findsOneWidget);
  });
}
