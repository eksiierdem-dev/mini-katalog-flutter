/// Ürün veri modeli.
/// JSON'dan Dart nesnesine (`fromJson`) ve tersine (`toJson`) dönüşüm sağlar.
class Product {
  final int id;
  final String name;
  final String tagline;
  final String description;
  final String price;
  final String currency;
  final String imageUrl;
  final String assetPath;
  final Map<String, String> specs;

  const Product({
    required this.id,
    required this.name,
    required this.tagline,
    required this.description,
    required this.price,
    required this.currency,
    required this.imageUrl,
    required this.assetPath,
    required this.specs,
  });

  /// JSON haritasından (Map) Product nesnesi üretir.
  factory Product.fromJson(Map<String, dynamic> json) {
    final rawImage = (json['image'] ?? '').toString();
    final uriSegments = Uri.tryParse(rawImage)?.pathSegments ?? const [];
    final fileName = uriSegments.isNotEmpty ? uriSegments.last : 'iphone.png';

    final rawSpecs = json['specs'];
    final parsedSpecs = <String, String>{};
    if (rawSpecs is Map) {
      for (final entry in rawSpecs.entries) {
        parsedSpecs[entry.key.toString()] = entry.value.toString();
      }
    }

    return Product(
      id: (json['id'] as num?)?.toInt() ?? 0,
      name: (json['name'] ?? '').toString(),
      tagline: (json['tagline'] ?? '').toString(),
      description: (json['description'] ?? '').toString(),
      price: (json['price'] ?? '\$0').toString(),
      currency: (json['currency'] ?? 'USD').toString(),
      imageUrl: rawImage,
      assetPath: 'assets/images/$fileName',
      specs: parsedSpecs,
    );
  }

  /// Product nesnesini tekrar JSON uyumlu Map yapısına çevirir.
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'tagline': tagline,
      'description': description,
      'price': price,
      'currency': currency,
      'image': imageUrl,
      'specs': specs,
    };
  }

  /// Fiyat metnindeki (`$1,299`) sayısal değeri sepet toplamı için çözümler.
  double get numericPrice {
    final cleaned = price.replaceAll(RegExp(r'[^0-9.]'), '');
    return double.tryParse(cleaned) ?? 0.0;
  }

  /// Ürün adına göre temel kategori etiketi döndürür.
  String get category {
    final lower = name.toLowerCase();
    if (lower.contains('iphone')) return 'iPhone';
    if (lower.contains('mac') || lower.contains('imac')) return 'Mac';
    if (lower.contains('ipad')) return 'iPad';
    if (lower.contains('watch') || lower.contains('vision')) {
      return 'Watch & Vision';
    }
    return 'Audio';
  }
}

/// Sepetteki bir ürünü ve seçilen adedini tutan model.
class CartItem {
  final Product product;
  int quantity;

  CartItem({
    required this.product,
    this.quantity = 1,
  });

  double get totalPrice => product.numericPrice * quantity;
}
