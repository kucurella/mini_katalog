// lib/models/product.dart
// Ürün veri modelini temsil eder.
// fromJson ile JSON'dan nesneye, toJson ile nesneden JSON'a dönüşüm sağlar.

class Product {
  final int id;
  final String name;
  final String brand;
  final String category;
  final double price;
  final double rating;
  final int stock;
  final String description;
  final String imageUrl;
  final Map<String, String> specs;

  const Product({
    required this.id,
    required this.name,
    required this.brand,
    required this.category,
    required this.price,
    required this.rating,
    required this.stock,
    required this.description,
    required this.imageUrl,
    required this.specs,
  });

  // JSON verisinden Product nesnesi oluşturur
  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['id'] as int,
      name: json['name'] as String,
      brand: json['brand'] as String,
      category: json['category'] as String,
      price: (json['price'] as num).toDouble(),
      rating: (json['rating'] as num).toDouble(),
      stock: json['stock'] as int,
      description: json['description'] as String,
      imageUrl: json['imageUrl'] as String,
      specs: Map<String, String>.from(json['specs'] as Map),
    );
  }

  // Product nesnesinden JSON Map'e dönüştürür
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'brand': brand,
      'category': category,
      'price': price,
      'rating': rating,
      'stock': stock,
      'description': description,
      'imageUrl': imageUrl,
      'specs': specs,
    };
  }

  // Fiyatı Türk Lirası formatında döndürür
  String get formattedPrice {
    return '₺${price.toStringAsFixed(2)}';
  }

  // Stok durumu metni
  String get stockStatus {
    if (stock == 0) return 'Stokta Yok';
    if (stock < 5) return 'Son $stock ürün!';
    return 'Stokta Var';
  }

  // Stok durumuna göre renk için bool değeri
  bool get isInStock => stock > 0;
}