import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import '../models/product.dart';

class ApiService {
  static const String baseUrl = 'https://your-api.com/api'; // TODO: kendi API'nizi koyun

  Future<bool> syncProducts(List<Product> products) async {
    try {
      final response = await http.post(
        Uri.parse('$baseUrl/sync'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode(products.map((p) => p.toMap()).toList()),
      );
      return response.statusCode == 200;
    } catch (e) {
      debugPrint('Sync error: $e');
      return false;
    }
  }
}
