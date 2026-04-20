# Mini Katalog Uygulaması

Teknoloji ürünlerini GridView ile listeleyen, detay sayfasına geçiş yapabilen ve basit bir sepet simülasyonu sunan Flutter eğitim projesi.

---

## Proje Hakkında

Bu proje, Flutter haftalık eğitimi kapsamında geliştirilen **Mini Katalog Uygulaması**'dır.  
Eğitimin hedeflediği tüm Flutter temel kavramlarını kapsayan, baştan sona tam işlevsel bir mobil uygulama taslağıdır.

### Özellikler

- Teknoloji ürünlerinin 2 sütunlu GridView ile listelenmesi
- Kategori bazlı filtreleme (Telefon, Laptop, Tablet, Aksesuar, Monitör)
- Ürün ismi ve marka bazlı arama
- Ürün detay sayfasına Navigator ile sayfa geçişi
- Route Arguments ile sayfalar arası veri taşıma
- Sepete ürün ekleme, adet güncelleme ve silme (state simülasyonu)
- JSON asset dosyasından veri okuma ve model sınıfı kullanımı
- Merkezi tema (mavi renk paleti, Material 3)

---

## Kullanılan Flutter Sürümü

```
Flutter 3.19.x (veya üzeri)
Dart SDK: >=3.0.0 <4.0.0
```

Sürümünüzü kontrol etmek için:

```bash
flutter --version
```

---

## Proje Yapısı

```
mini_katalog/
├── lib/
│   ├── main.dart                        # Uygulama giriş noktası, Named Routes
│   ├── models/
│   │   └── product.dart                 # Ürün veri modeli (fromJson/toJson)
│   ├── data/
│   │   └── product_data.dart            # JSON yükleme, filtreleme, arama
│   ├── screens/
│   │   ├── home_screen.dart             # Ana ekran (BottomNavigationBar)
│   │   ├── product_list_screen.dart     # Ürün listesi (GridView)
│   │   ├── product_detail_screen.dart   # Ürün detayı (Route Arguments)
│   │   └── cart_screen.dart             # Sepet ekranı
│   ├── widgets/
│   │   └── product_card.dart            # Yeniden kullanılabilir ürün kartı
│   └── theme/
│       └── app_theme.dart               # Merkezi tema tanımları
├── assets/
│   └── data/
│       └── products.json                # Mock ürün verisi (8 ürün)
├── pubspec.yaml
└── README.md
```

---

## Çalıştırma Adımları

### 1. Repoyu klonla

```bash
git clone https://github.com/KULLANICI_ADIN/mini_katalog.git
cd mini_katalog
```

### 2. Bağımlılıkları yükle

```bash
flutter pub get
```

### 3. Emülatör veya cihazı başlat

Android Studio üzerinden bir emülatör başlatın ya da fiziksel bir Android cihazı USB ile bağlayın.

Bağlı cihazları görmek için:

```bash
flutter devices
```

### 4. Uygulamayı çalıştır

```bash
flutter run
```

### 5. Release APK oluşturma (opsiyonel)

```bash
flutter build apk --release
```

APK çıktısı: `build/app/outputs/flutter-apk/app-release.apk`

---

## Ekran Görüntüleri

| Ürün Listesi | Ürün Detayı | Sepet |
|:---:|:---:|:---:|
| ![Ürün Listesi](screenshots/product_list.png) | ![Ürün Detayı](screenshots/product_detail.png) | ![Sepet](screenshots/cart.png) |

> Ekran görüntülerini almak için emülatörde uygulamayı çalıştırıp `screenshots/` klasörüne ekleyin.

---

## Öğrenilen Kavramlar

| Konu | Uygulama |
|---|---|
| StatelessWidget / StatefulWidget | `ProductCard`, `HomeScreen` |
| Named Routes | `main.dart` → `/detail` |
| Route Arguments | `ProductDetailScreen` |
| GridView.builder | `ProductListScreen` |
| ListView.builder | `CartScreen` |
| JSON okuma (rootBundle) | `ProductData.loadProducts()` |
| fromJson / toJson | `Product` model sınıfı |
| State yönetimi | `HomeScreen` → `cartItems` Map |
| Tema merkezi yönetim | `AppTheme` sınıfı |
| Asset yönetimi | `pubspec.yaml` + `assets/data/` |

---

## Geliştirici

Eğitim kapsamında geliştirilmiştir.  
Flutter Temel Eğitimi · 5 Günlük Program