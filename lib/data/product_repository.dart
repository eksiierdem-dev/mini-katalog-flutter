import 'dart:convert';
import 'package:flutter/services.dart' show rootBundle;
import '../models/product.dart';

/// Yerel JSON asset kaynağından ürün listesini yükleyen yardımcı servis.
class ProductRepository {
  static const String _productsAssetPath = 'assets/data/products.json';

  /// `assets/data/products.json` dosyasını okuyup Product listesine dönüştürür.
  Future<List<Product>> loadProducts() async {
    final rawJson = await rootBundle.loadString(_productsAssetPath);
    final decoded = jsonDecode(rawJson);

    if (decoded is Map<String, dynamic> && decoded['data'] is List) {
      final list = decoded['data'] as List<dynamic>;
      return list
          .whereType<Map<String, dynamic>>()
          .map(Product.fromJson)
          .toList();
    }

    if (decoded is List) {
      return decoded
          .whereType<Map<String, dynamic>>()
          .map(Product.fromJson)
          .toList();
    }

    return const [];
  }
}
