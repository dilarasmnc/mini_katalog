# Mini Katalog Uygulaması

Flutter ile geliştirilmiş, gerçek API'den veri çeken basit bir ürün
katalog mobil uygulaması.

## Özellikler

- Gerçek API'den ürün listesi çekme (wantapi.com)
- GridView ile kart tabanlı ürün listesi
- Ürün detay sayfası (açıklama + teknik özellikler)
- Kategori filtreleme (iPhone, Mac, iPad, Watch, AirPods, HomePod)
- Arama özelliği
- Sepete ürün ekleme / çıkarma
- Yükleniyor / hata / boş durum ekranları
- Pull-to-refresh ile listeyi yenileme

## Kullanılan Flutter Sürümü

Flutter 3.x — Dart 3.0+

## Bağımlılıklar

- `http: ^1.2.0` — API istekleri için

## API

- Ürün verileri: https://wantapi.com/products.php
- Banner görseli: https://wantapi.com/assets/banner.png


## Proje Yapısı

```
lib/
├── main.dart
├── models/product.dart
├── services/product_service.dart
├── screens/
│   ├── home_screen.dart
│   ├── detail_screen.dart
│   └── cart_screen.dart
└── widgets/product_card.dart
```