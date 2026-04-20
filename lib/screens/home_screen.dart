// lib/screens/home_screen.dart
// Uygulamanın ana ekranı.
// BottomNavigationBar ile Ürün Listesi ve Sepet ekranları arasında geçiş sağlar.
// StatefulWidget: aktif sekme indeksini tutar.

import 'package:flutter/material.dart';
import '../models/product.dart';
import '../theme/app_theme.dart';
import 'product_list_screen.dart';
import 'cart_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _currentIndex = 0;

  // Sepet: ürün id → adet (state simülasyonu)
  final Map<int, int> _cartItems = {};
  List<Product> _allProducts = [];

  // Alt sekme indeksine göre hangi widget gösterileceğini belirler
  List<Widget> get _screens => [
        ProductListScreen(
          cartItems: _cartItems,
          onProductsLoaded: (products) {
            setState(() => _allProducts = products);
          },
          onAddToCart: _addToCart,
        ),
        CartScreen(
          cartItems: _cartItems,
          allProducts: _allProducts,
          onRemoveFromCart: _removeFromCart,
          onUpdateQuantity: _updateQuantity,
        ),
      ];

  // Sepete ürün ekleme mantığı
  void _addToCart(Product product) {
    setState(() {
      _cartItems[product.id] = (_cartItems[product.id] ?? 0) + 1;
    });

    // Kullanıcıya bildirim göster (SnackBar)
    ScaffoldMessenger.of(context).clearSnackBars();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('${product.name} sepete eklendi'),
        backgroundColor: AppTheme.primaryBlue,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        duration: const Duration(seconds: 2),
        action: SnackBarAction(
          label: 'Sepete Git',
          textColor: Colors.white,
          onPressed: () => setState(() => _currentIndex = 1),
        ),
      ),
    );
  }

  // Sepetten ürün silme
  void _removeFromCart(int productId) {
    setState(() => _cartItems.remove(productId));
  }

  // Sepetteki ürün adedini güncelleme
  void _updateQuantity(int productId, int quantity) {
    setState(() {
      if (quantity <= 0) {
        _cartItems.remove(productId);
      } else {
        _cartItems[productId] = quantity;
      }
    });
  }

  // Sepetteki toplam ürün sayısı (badge için)
  int get _totalCartCount =>
      _cartItems.values.fold(0, (sum, count) => sum + count);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // IndexedStack: tüm ekranları bellekte tutar, seçilene göre gösterir
      body: IndexedStack(
        index: _currentIndex,
        children: _screens,
      ),

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) => setState(() => _currentIndex = index),
        items: [
          // Ürünler sekmesi
          const BottomNavigationBarItem(
            icon: Icon(Icons.grid_view_rounded),
            activeIcon: Icon(Icons.grid_view_rounded),
            label: 'Ürünler',
          ),
          // Sepet sekmesi - ürün varsa badge göster
          BottomNavigationBarItem(
            icon: Badge(
              isLabelVisible: _totalCartCount > 0,
              label: Text(
                _totalCartCount.toString(),
                style: const TextStyle(fontSize: 10),
              ),
              child: const Icon(Icons.shopping_cart_outlined),
            ),
            activeIcon: Badge(
              isLabelVisible: _totalCartCount > 0,
              label: Text(
                _totalCartCount.toString(),
                style: const TextStyle(fontSize: 10),
              ),
              child: const Icon(Icons.shopping_cart_rounded),
            ),
            label: 'Sepet',
          ),
        ],
      ),
    );
  }
}