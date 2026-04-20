// lib/main.dart
// Uygulamanın başlangıç noktası.
// MaterialApp, tema ve Named Routes burada tanımlanır.

import 'package:flutter/material.dart';
import 'theme/app_theme.dart';
import 'screens/home_screen.dart';
import 'screens/product_detail_screen.dart';

void main() {
  // Flutter widget binding'i başlatmak için gerekli
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const MiniKatalogApp());
}

class MiniKatalogApp extends StatelessWidget {
  const MiniKatalogApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Mini Katalog',

      // Hata ayıklama banner'ını gizle
      debugShowCheckedModeBanner: false,

      // Merkezi tema (mavi)
      theme: AppTheme.lightTheme,

      // Başlangıç rotası
      initialRoute: '/',

      // Named Routes tanımları
      // Bu sayede Navigator.pushNamed ile sayfa geçişi yapabiliriz
      routes: {
        '/': (context) => const HomeScreen(),
        '/detail': (context) => const ProductDetailScreen(),
      },

      // Tanımsız route için fallback
      onUnknownRoute: (settings) {
        return MaterialPageRoute(
          builder: (context) => Scaffold(
            appBar: AppBar(title: const Text('Sayfa Bulunamadı')),
            body: const Center(
              child: Text(
                '404 - Sayfa bulunamadı',
                style: TextStyle(fontSize: 18, color: AppTheme.textSecondary),
              ),
            ),
          ),
        );
      },
    );
  }
}