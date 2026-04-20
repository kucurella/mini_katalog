// lib/screens/cart_screen.dart
// Sepet ekranı.
// Kullanıcının eklediği ürünleri listeler, adet güncelleme ve silme işlemleri yapar.
// StatelessWidget: state HomeScreen'de tutulur, callback'lerle güncellenir.

import 'package:flutter/material.dart';
import '../models/product.dart';
import '../theme/app_theme.dart';

class CartScreen extends StatelessWidget {
  final Map<int, int> cartItems;       // ürün id → adet
  final List<Product> allProducts;     // tüm ürünler (id ile eşleştirmek için)
  final Function(int) onRemoveFromCart;
  final Function(int, int) onUpdateQuantity;

  const CartScreen({
    super.key,
    required this.cartItems,
    required this.allProducts,
    required this.onRemoveFromCart,
    required this.onUpdateQuantity,
  });

  // Sepetteki ürün nesnelerini döndürür
  List<Product> get _cartProducts {
    return cartItems.keys
        .map((id) => allProducts.firstWhere((p) => p.id == id))
        .toList();
  }

  // Toplam tutar
  double get _totalPrice {
    double total = 0;
    for (final product in _cartProducts) {
      total += product.price * (cartItems[product.id] ?? 0);
    }
    return total;
  }

  @override
  Widget build(BuildContext context) {
    final products = _cartProducts;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Sepetim'),
        automaticallyImplyLeading: false,
      ),
      body: products.isEmpty
          ? _buildEmptyCart(context)
          : Column(
              children: [
                // Ürün listesi
                Expanded(
                  child: ListView.separated(
                    padding: const EdgeInsets.all(16),
                    itemCount: products.length,
                    separatorBuilder: (_, __) => const SizedBox(height: 12),
                    itemBuilder: (context, index) {
                      return _buildCartItem(context, products[index]);
                    },
                  ),
                ),

                // Toplam ve sipariş butonu
                _buildOrderSummary(context),
              ],
            ),
    );
  }

  Widget _buildEmptyCart(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.shopping_cart_outlined,
            size: 80,
            color: Colors.grey.shade300,
          ),
          const SizedBox(height: 16),
          Text(
            'Sepetiniz boş',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w600,
              color: Colors.grey.shade500,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Ürünleri keşfetmeye başlayın',
            style: TextStyle(color: Colors.grey.shade400, fontSize: 14),
          ),
        ],
      ),
    );
  }

  Widget _buildCartItem(BuildContext context, Product product) {
    final quantity = cartItems[product.id] ?? 1;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Row(
          children: [
            // Ürün küçük görseli
            Container(
              width: 72,
              height: 72,
              decoration: BoxDecoration(
                color: AppTheme.accentBlue,
                borderRadius: BorderRadius.circular(10),
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: Image.network(
                  product.imageUrl,
                  fit: BoxFit.cover,
                  errorBuilder: (_, __, ___) => const Icon(
                    Icons.devices,
                    color: AppTheme.primaryBlue,
                    size: 32,
                  ),
                ),
              ),
            ),
            const SizedBox(width: 12),

            // Ürün bilgisi
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    product.name,
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: AppTheme.textPrimary,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    product.formattedPrice,
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w700,
                      color: AppTheme.primaryBlue,
                    ),
                  ),
                ],
              ),
            ),

            // Adet kontrolü
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                // Ürünü kaldır
                GestureDetector(
                  onTap: () => onRemoveFromCart(product.id),
                  child: const Icon(
                    Icons.delete_outline_rounded,
                    color: AppTheme.errorRed,
                    size: 20,
                  ),
                ),
                const SizedBox(height: 8),

                // +/- adet kontrolü
                Container(
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.grey.shade200),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Row(
                    children: [
                      // Azalt
                      _QuantityButton(
                        icon: Icons.remove_rounded,
                        onTap: () => onUpdateQuantity(product.id, quantity - 1),
                      ),
                      // Adet göstergesi
                      Container(
                        width: 32,
                        alignment: Alignment.center,
                        child: Text(
                          '$quantity',
                          style: const TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                      // Artır
                      _QuantityButton(
                        icon: Icons.add_rounded,
                        onTap: () => onUpdateQuantity(product.id, quantity + 1),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildOrderSummary(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.06),
            blurRadius: 12,
            offset: const Offset(0, -4),
          ),
        ],
      ),
      child: Column(
        children: [
          // Toplam tutar satırı
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Toplam',
                style: TextStyle(
                  fontSize: 16,
                  color: AppTheme.textSecondary,
                ),
              ),
              Text(
                '₺${_totalPrice.toStringAsFixed(2)}',
                style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w700,
                  color: AppTheme.primaryBlue,
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),

          // Sipariş ver butonu
          SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              onPressed: () => _showOrderConfirmation(context),
              icon: const Icon(Icons.check_circle_outline_rounded, size: 20),
              label: const Text('Siparişi Tamamla'),
            ),
          ),
        ],
      ),
    );
  }

  // Sipariş simülasyonu - dialog gösterir
  void _showOrderConfirmation(BuildContext context) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: const Row(
          children: [
            Icon(Icons.check_circle_rounded,
                color: AppTheme.successGreen, size: 28),
            SizedBox(width: 8),
            Text('Sipariş Verildi!'),
          ],
        ),
        content: Text(
          '${_cartProducts.length} ürün için siparişiniz alındı.\n'
          'Toplam: ₺${_totalPrice.toStringAsFixed(2)}',
          style: const TextStyle(color: AppTheme.textSecondary),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text(
              'Tamam',
              style: TextStyle(color: AppTheme.primaryBlue),
            ),
          ),
        ],
      ),
    );
  }
}

// Küçük + / - butonu için yardımcı widget
class _QuantityButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;

  const _QuantityButton({required this.icon, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 28,
        height: 28,
        alignment: Alignment.center,
        child: Icon(icon, size: 16, color: AppTheme.primaryBlue),
      ),
    );
  }
}