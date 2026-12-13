# Carex Store - Flutter Ürün Detay Uygulaması

## Proje Açıklaması

Carex Store, Dart programlama dili ve Flutter framework'ü kullanılarak geliştirilmiş bir mobil uygulamadır. Uygulama, bir API üzerinden ürün verilerini alarak kullanıcıya basit ve kullanışlı bir arayüz üzerinden sunar.

Kullanıcılar uygulama üzerinden ürünleri listeleyebilir, arama yapabilir, ürün detaylarını görüntüleyebilir ve seçtikleri ürünleri alışveriş sepetine ekleyebilir.

## Özellikler

- **API Entegrasyonu:** Harici bir API üzerinden ürün verilerini getirir.
- **Ürün Listeleme:** Ürünleri GridView kullanarak ızgara düzeninde görüntüler.
- **Ürün Arama:** Marka (Make), model (Model), yıl (Year) gibi birden fazla veri alanına göre arama yapabilir.
- **Ürün Detayları:** Seçilen ürünün detay sayfasına geçiş yapılmasını sağlar.
- **Alışveriş Sepeti:** Ürünlerin sepete eklenmesini ve sepetten çıkarılmasını sağlar.
- **Yenileme:** RefreshIndicator kullanarak sayfayı aşağı çekme hareketiyle ürün verilerini yeniden getirir.
- **Yüklenme ve Hata Yönetimi:** API istekleri sırasında yüklenme durumunu ve oluşabilecek hataları yönetir.

## Kullanılan Teknolojiler

- Flutter 3.50.1
- Dart 3.14.0
- REST API
- Material UI
- HTTP İstekleri

## Gereksinimler

- Flutter SDK 3.50.1
- Dart SDK (Flutter SDK ile birlikte gelir.)
- Android Studio (Emülatör için)
- Visual Studio Code

## Flutter Sürümü

Proje aşağıdaki Flutter sürümü kullanılarak geliştirilmiştir:

- **Flutter SDK:** 3.50.1
- **Dart SDK:** Flutter SDK ile birlikte gelen sürüm.

Kurulu Flutter sürümünü kontrol etmek için aşağıdaki komutu kullanabilirsiniz:

```bash
flutter --version
```

## Proje Klasör Yapısı

```text
lib/
├── components/
│   ├── empty_card_box.dart
│   └── icon_cart_button.dart
│   └── mini_card.dart
│   └── searching_box_empty.dart
│   └── vehicle_card_tile.dart
│
├── models/
│   └── vehicle_model.dart
│
├── services/
│   └── api_service.dart
│
├── views/
│   └── allproduct_screen.dart
│   └── cart_screen.dart
│   └── product_detail_screen.dart
│
└── main.dart
```

## Projenin Amacı

Bu projenin temel amacı Flutter ile mobil uygulama geliştirme sürecinde pratik kazanmaktır. API entegrasyonu, veri yönetimi, arama işlemleri ve sayfalar arası gezinme gibi temel mobil uygulama geliştirme konularının uygulanması hedeflenmiştir.