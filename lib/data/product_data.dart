import 'dart:convert';
import 'package:flutter/services.dart';
import '../models/product.dart';

class ProductData {
  static Future<List<Product>> loadProducts() async {
    try {
      final String jsonString =
          await rootBundle.loadString('assets/data/products.json');
      final List<dynamic> jsonList = json.decode(jsonString) as List<dynamic>;
      return jsonList
          .map((json) => Product.fromJson(json as Map<String, dynamic>))
          .toList();
    } catch (e) {
      return _fallbackProducts();
    }
  }

  static List<Product> _fallbackProducts() {
    const jsonString = '''
[
  {"id":1,"name":"iPhone 15 Pro","brand":"Apple","category":"Telefon","price":54999.99,"rating":4.8,"stock":12,"description":"A17 Pro çip, titanyum tasarım, 48MP kamera sistemi ve USB-C ile gelen en güçlü iPhone.","imageUrl":"https://via.placeholder.com/300x300/1E40AF/FFFFFF?text=iPhone+15+Pro","specs":{"İşlemci":"Apple A17 Pro","Ekran":"6.1 inç","RAM":"8 GB","Depolama":"256 GB","Batarya":"3274 mAh"}},
  {"id":2,"name":"Samsung Galaxy S24 Ultra","brand":"Samsung","category":"Telefon","price":49999.99,"rating":4.7,"stock":8,"description":"Snapdragon 8 Gen 3, entegre S Pen, 200MP kamera ile amiral gemisi Android telefon.","imageUrl":"https://via.placeholder.com/300x300/1E40AF/FFFFFF?text=Galaxy+S24","specs":{"İşlemci":"Snapdragon 8 Gen 3","Ekran":"6.8 inç","RAM":"12 GB","Depolama":"256 GB","Batarya":"5000 mAh"}},
  {"id":3,"name":"MacBook Pro 14","brand":"Apple","category":"Laptop","price":74999.99,"rating":4.9,"stock":5,"description":"M3 Pro çip ile inanılmaz performans sunan profesyonel laptop.","imageUrl":"https://via.placeholder.com/300x300/1E40AF/FFFFFF?text=MacBook+Pro","specs":{"İşlemci":"Apple M3 Pro","Ekran":"14.2 inç","RAM":"18 GB","Depolama":"512 GB SSD","Batarya":"70 Wh"}},
  {"id":4,"name":"Dell XPS 15","brand":"Dell","category":"Laptop","price":52999.99,"rating":4.6,"stock":7,"description":"Intel Core i7 ve RTX 4060 ile güçlü performans sunan premium laptop.","imageUrl":"https://via.placeholder.com/300x300/1E40AF/FFFFFF?text=Dell+XPS+15","specs":{"İşlemci":"Intel Core i7","Ekran":"15.6 inç OLED","RAM":"16 GB","Depolama":"512 GB SSD","Batarya":"86 Wh"}},
  {"id":5,"name":"Sony WH-1000XM5","brand":"Sony","category":"Aksesuar","price":8999.99,"rating":4.8,"stock":20,"description":"Sektörün en iyi gürültü engelleme özelliğine sahip kablosuz kulaklık.","imageUrl":"https://via.placeholder.com/300x300/1E40AF/FFFFFF?text=Sony+WH-1000XM5","specs":{"Sürücü":"30mm","ANC":"Evet","Bağlantı":"Bluetooth 5.2","Pil":"30 saat","Ağırlık":"250 g"}},
  {"id":6,"name":"iPad Pro 12.9","brand":"Apple","category":"Tablet","price":44999.99,"rating":4.7,"stock":9,"description":"M2 çip ile masaüstü sınıfı performans sunan profesyonel tablet.","imageUrl":"https://via.placeholder.com/300x300/1E40AF/FFFFFF?text=iPad+Pro","specs":{"İşlemci":"Apple M2","Ekran":"12.9 inç","RAM":"8 GB","Depolama":"256 GB","Bağlantı":"Wi-Fi 6E"}},
  {"id":7,"name":"Logitech MX Master 3S","brand":"Logitech","category":"Aksesuar","price":2499.99,"rating":4.9,"stock":35,"description":"8000 DPI hassasiyetiyle profesyonel kullanım için tasarlanmış kablosuz mouse.","imageUrl":"https://via.placeholder.com/300x300/1E40AF/FFFFFF?text=MX+Master+3S","specs":{"DPI":"200-8000","Bağlantı":"Bluetooth","Pil":"70 gün","Ağırlık":"141 g","Uyumluluk":"Win/Mac/Linux"}},
  {"id":8,"name":"Samsung 27 4K Monitor","brand":"Samsung","category":"Monitör","price":14999.99,"rating":4.5,"stock":14,"description":"IPS panel, 4K çözünürlük ve HDR600 desteğiyle profesyonel monitör.","imageUrl":"https://via.placeholder.com/300x300/1E40AF/FFFFFF?text=Samsung+4K","specs":{"Çözünürlük":"3840x2160","Panel":"IPS","Yenileme":"60 Hz","HDR":"HDR600","Girişler":"USB-C, HDMI"}}
]
''';
    final List<dynamic> jsonList = json.decode(jsonString) as List<dynamic>;
    return jsonList
        .map((j) => Product.fromJson(j as Map<String, dynamic>))
        .toList();
  }

  static List<Product> filterByCategory(List<Product> products, String category) {
    if (category == 'Tümü') return products;
    return products.where((p) => p.category == category).toList();
  }

  static List<Product> search(List<Product> products, String query) {
    if (query.isEmpty) return products;
    final lowerQuery = query.toLowerCase();
    return products
        .where((p) =>
            p.name.toLowerCase().contains(lowerQuery) ||
            p.brand.toLowerCase().contains(lowerQuery) ||
            p.category.toLowerCase().contains(lowerQuery))
        .toList();
  }

  static List<String> getCategories(List<Product> products) {
    final categories = products.map((p) => p.category).toSet().toList();
    categories.sort();
    return ['Tümü', ...categories];
  }
}