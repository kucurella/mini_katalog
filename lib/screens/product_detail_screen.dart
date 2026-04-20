// lib/screens/product_detail_screen.dart
// Ürün detay sayfası.
// Navigator.pushNamed ile route argument olarak gelen Product nesnesini gösterir.
// Teknik özellikler tablosu, rating, stok bilgisi ve sepete ekle butonu içerir.

import 'package:flutter/material.dart';
import '../models/product.dart';
import '../theme/app_theme.dart';

class ProductDetailScreen extends StatefulWidget {
  const ProductDetailScreen({super.key});

  @override
  State<ProductDetailScreen> createState() => _ProductDetailScreenState();
}

class _ProductDetailScreenState extends State<ProductDetailScreen> {
  bool _addedToCart = false;

  @override
  Widget build(BuildContext context) {
    // Route arguments'tan verileri alıyoruz
    final args =
        ModalRoute.of(context)!.settings.arguments as Map<String, dynamic>;
    final product = args['product'] as Product;
    final cartItems = args['cartItems'] as Map<int, int>;
    final onAddToCart = args['onAddToCart'] as Function(Product);

    // Bu ürün sepette mi?
    final isInCart = cartItems.containsKey(product.id);
    final cartCount = cartItems[product.id] ?? 0;

    return Scaffold(
      // Transparan AppBar - görselin üzerine binmesi için
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: GestureDetector(
          onTap: () => Navigator.pop(context),
          child: Container(
            margin: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.1),
                  blurRadius: 8,
                )
              ],
            ),
            child: const Icon(
              Icons.arrow_back_ios_new_rounded,
              color: AppTheme.primaryBlue,
              size: 18,
            ),
          ),
        ),
      ),

      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Ürün görseli
            _buildHeroImage(product),

            // İçerik alanı
            Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Kategori etiketi
                  _buildCategoryBadge(product),
                  const SizedBox(height: 8),

                  // Ürün adı
                  Text(
                    product.name,
                    style: const TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.w700,
                      color: AppTheme.textPrimary,
                      height: 1.2,
                    ),
                  ),
                  const SizedBox(height: 4),

                  // Marka
                  Text(
                    product.brand,
                    style: const TextStyle(
                      fontSize: 15,
                      color: AppTheme.textSecondary,
                    ),
                  ),
                  const SizedBox(height: 16),

                  // Rating ve stok satırı
                  _buildRatingAndStock(product),
                  const SizedBox(height: 20),

                  // Açıklama
                  _buildSection(
                    title: 'Hakkında',
                    child: Text(
                      product.description,
                      style: const TextStyle(
                        fontSize: 14,
                        color: AppTheme.textSecondary,
                        height: 1.6,
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),

                  // Teknik özellikler tablosu
                  _buildSection(
                    title: 'Teknik Özellikler',
                    child: _buildSpecsTable(product),
                  ),
                  const SizedBox(height: 24),

                  // Fiyat ve sepet butonu
                  _buildAddToCartSection(
                    context,
                    product,
                    isInCart,
                    cartCount,
                    onAddToCart,
                  ),

                  // Alt boşluk
                  const SizedBox(height: 20),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeroImage(Product product) {
    return Container(
      height: 280,
      width: double.infinity,
      color: AppTheme.accentBlue,
      child: Image.network(
        product.imageUrl,
        fit: BoxFit.cover,
        errorBuilder: (_, __, ___) => const Center(
          child: Icon(Icons.devices, size: 80, color: AppTheme.primaryBlue),
        ),
      ),
    );
  }

  Widget _buildCategoryBadge(Product product) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
      decoration: BoxDecoration(
        color: AppTheme.accentBlue,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        product.category,
        style: const TextStyle(
          color: AppTheme.primaryBlue,
          fontSize: 12,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }

  Widget _buildRatingAndStock(Product product) {
    return Row(
      children: [
        // Rating
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
          decoration: BoxDecoration(
            color: AppTheme.warningAmber.withOpacity(0.1),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Row(
            children: [
              const Icon(Icons.star_rounded,
                  color: AppTheme.warningAmber, size: 16),
              const SizedBox(width: 4),
              Text(
                product.rating.toString(),
                style: const TextStyle(
                  fontWeight: FontWeight.w700,
                  color: AppTheme.textPrimary,
                  fontSize: 14,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(width: 12),

        // Stok durumu
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
          decoration: BoxDecoration(
            color: product.isInStock
                ? AppTheme.successGreen.withOpacity(0.1)
                : AppTheme.errorRed.withOpacity(0.1),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Row(
            children: [
              Icon(
                product.isInStock
                    ? Icons.check_circle_outline_rounded
                    : Icons.cancel_outlined,
                color: product.isInStock
                    ? AppTheme.successGreen
                    : AppTheme.errorRed,
                size: 16,
              ),
              const SizedBox(width: 4),
              Text(
                product.stockStatus,
                style: TextStyle(
                  fontWeight: FontWeight.w600,
                  color: product.isInStock
                      ? AppTheme.successGreen
                      : AppTheme.errorRed,
                  fontSize: 13,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  // Başlık + içerik sarmalayan bölüm
  Widget _buildSection({required String title, required Widget child}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(
            fontSize: 17,
            fontWeight: FontWeight.w700,
            color: AppTheme.textPrimary,
          ),
        ),
        const SizedBox(height: 10),
        child,
      ],
    );
  }

  // Teknik özellikler tablosu
  Widget _buildSpecsTable(Product product) {
    final entries = product.specs.entries.toList();
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade100),
      ),
      child: ListView.separated(
        physics: const NeverScrollableScrollPhysics(),
        shrinkWrap: true,
        itemCount: entries.length,
        separatorBuilder: (_, __) =>
            Divider(height: 1, color: Colors.grey.shade100),
        itemBuilder: (context, index) {
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 11),
            child: Row(
              children: [
                Expanded(
                  flex: 2,
                  child: Text(
                    entries[index].key,
                    style: const TextStyle(
                      fontSize: 13,
                      color: AppTheme.textSecondary,
                    ),
                  ),
                ),
                Expanded(
                  flex: 3,
                  child: Text(
                    entries[index].value,
                    style: const TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      color: AppTheme.textPrimary,
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildAddToCartSection(
    BuildContext context,
    Product product,
    bool isInCart,
    int cartCount,
    Function(Product) onAddToCart,
  ) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: AppTheme.primaryBlue.withOpacity(0.08),
            blurRadius: 20,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          // Fiyat
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Fiyat',
                style: TextStyle(
                  fontSize: 12,
                  color: AppTheme.textSecondary,
                ),
              ),
              Text(
                product.formattedPrice,
                style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w700,
                  color: AppTheme.primaryBlue,
                ),
              ),
            ],
          ),
          const Spacer(),

          // Sepete ekle butonu
          ElevatedButton.icon(
            onPressed: product.isInStock
                ? () {
                    onAddToCart(product);
                    setState(() => _addedToCart = true);
                  }
                : null,
            icon: Icon(
              _addedToCart || isInCart
                  ? Icons.check_rounded
                  : Icons.add_shopping_cart_rounded,
              size: 18,
            ),
            label: Text(
              !product.isInStock
                  ? 'Stokta Yok'
                  : isInCart
                      ? 'Sepette ($cartCount)'
                      : 'Sepete Ekle',
            ),
            style: ElevatedButton.styleFrom(
              backgroundColor: !product.isInStock
                  ? Colors.grey
                  : isInCart
                      ? AppTheme.successGreen
                      : AppTheme.primaryBlue,
            ),
          ),
        ],
      ),
    );
  }
}