// lib/screens/product_list_screen.dart
// Ürünlerin GridView ile listelendiği ana içerik ekranı.
// Arama çubuğu ve kategori filtresi içerir.
// StatefulWidget: arama sorgusu ve seçili kategori state'i tutar.

import 'package:flutter/material.dart';
import '../models/product.dart';
import '../data/product_data.dart';
import '../theme/app_theme.dart';
import '../widgets/product_card.dart';
import 'product_detail_screen.dart';

class ProductListScreen extends StatefulWidget {
  final Map<int, int> cartItems;
  final Function(List<Product>) onProductsLoaded;
  final Function(Product) onAddToCart;

  const ProductListScreen({
    super.key,
    required this.cartItems,
    required this.onProductsLoaded,
    required this.onAddToCart,
  });

  @override
  State<ProductListScreen> createState() => _ProductListScreenState();
}

class _ProductListScreenState extends State<ProductListScreen> {
  List<Product> _allProducts = [];
  List<Product> _filteredProducts = [];
  List<String> _categories = [];
  String _selectedCategory = 'Tümü';
  String _searchQuery = '';
  bool _isLoading = true;

  final TextEditingController _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _loadProducts();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  // JSON'dan ürünleri asenkron olarak yükler
  Future<void> _loadProducts() async {
    try {
      final products = await ProductData.loadProducts();
      final categories = ProductData.getCategories(products);

      setState(() {
        _allProducts = products;
        _filteredProducts = products;
        _categories = categories;
        _isLoading = false;
      });

      // Ana ekrana ürünleri bildir (sepet için gerekli)
      widget.onProductsLoaded(products);
    } catch (e) {
      setState(() => _isLoading = false);
    }
  }

  // Arama ve kategori filtresini birlikte uygular
  void _applyFilters() {
    setState(() {
      List<Product> result = _allProducts;
      result = ProductData.filterByCategory(result, _selectedCategory);
      result = ProductData.search(result, _searchQuery);
      _filteredProducts = result;
    });
  }

  // Ürün detay sayfasına geçiş - Named Route kullanımı
  void _navigateToDetail(Product product) {
    Navigator.pushNamed(
      context,
      '/detail',
      arguments: {
        'product': product,
        'cartItems': widget.cartItems,
        'onAddToCart': widget.onAddToCart,
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Mini Katalog'),
        actions: [
          // Toplam ürün sayısı
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: Center(
              child: Text(
                '${_filteredProducts.length} ürün',
                style: const TextStyle(
                  color: Colors.white70,
                  fontSize: 13,
                ),
              ),
            ),
          ),
        ],
      ),
      body: _isLoading
          ? const Center(
              child: CircularProgressIndicator(color: AppTheme.primaryBlue),
            )
          : Column(
              children: [
                // Arama çubuğu ve filtre alanı
                _buildSearchAndFilter(),

                // GridView ürün listesi
                Expanded(child: _buildProductGrid()),
              ],
            ),
    );
  }

  Widget _buildSearchAndFilter() {
    return Container(
      color: AppTheme.primaryBlue,
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
      child: Column(
        children: [
          // Arama çubuğu
          TextField(
            controller: _searchController,
            onChanged: (value) {
              _searchQuery = value;
              _applyFilters();
            },
            style: const TextStyle(fontSize: 14),
            decoration: InputDecoration(
              hintText: 'Ürün, marka veya kategori ara...',
              prefixIcon: const Icon(Icons.search_rounded),
              suffixIcon: _searchQuery.isNotEmpty
                  ? IconButton(
                      icon: const Icon(Icons.clear_rounded),
                      onPressed: () {
                        _searchController.clear();
                        _searchQuery = '';
                        _applyFilters();
                      },
                    )
                  : null,
            ),
          ),
          const SizedBox(height: 10),

          // Kategori filtreleri (yatay kaydırılabilir chip listesi)
          SizedBox(
            height: 36,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: _categories.length,
              separatorBuilder: (_, __) => const SizedBox(width: 8),
              itemBuilder: (context, index) {
                final category = _categories[index];
                final isSelected = category == _selectedCategory;
                return FilterChip(
                  label: Text(
                    category,
                    style: TextStyle(
                      color: isSelected
                          ? Colors.white
                          : AppTheme.textPrimary,
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  selected: isSelected,
                  onSelected: (_) {
                    setState(() => _selectedCategory = category);
                    _applyFilters();
                  },
                  backgroundColor: Colors.white,
                  selectedColor: AppTheme.primaryBlueDark,
                  checkmarkColor: Colors.white,
                  side: BorderSide(
                    color: isSelected
                        ? AppTheme.primaryBlueDark
                        : Colors.white.withOpacity(0.5),
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildProductGrid() {
    if (_filteredProducts.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.search_off_rounded,
                size: 64, color: Colors.grey.shade300),
            const SizedBox(height: 16),
            Text(
              'Sonuç bulunamadı',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w600,
                color: Colors.grey.shade500,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Farklı bir arama terimi deneyin',
              style: TextStyle(color: Colors.grey.shade400, fontSize: 14),
            ),
          ],
        ),
      );
    }

    return GridView.builder(
      padding: const EdgeInsets.all(16),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,      // 2 sütunlu grid
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
        childAspectRatio: 0.62, // Kart boy/en oranı
      ),
      itemCount: _filteredProducts.length,
      itemBuilder: (context, index) {
        final product = _filteredProducts[index];
        return ProductCard(
          product: product,
          onTap: () => _navigateToDetail(product),
          onAddToCart: () => widget.onAddToCart(product),
        );
      },
    );
  }
}