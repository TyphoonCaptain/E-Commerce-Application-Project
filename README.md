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
- Dart SDK 3.14.0
- Visual Studio Code
- Android Studio (Android emülatörü oluşturmak için)
- Android Emülatör veya fiziksel Android cihaz

## Flutter Sürümü

Proje aşağıdaki sürümler kullanılarak geliştirilmiştir:

- **Flutter SDK:** 3.50.1
- **Dart SDK:** 3.14.0

Kurulu Flutter ve Dart sürümlerini kontrol etmek için aşağıdaki komutu kullanabilirsiniz:

```bash
flutter --version
```

## Proje Klasör Yapısı

```text
lib/
├── components/
│   ├── empty_card_box.dart
│   ├── icon_cart_button.dart
│   ├── mini_card.dart
│   ├── searching_box_empty.dart
│   └── vehicle_card_tile.dart
│
├── models/
│   └── vehicle_model.dart
│
├── services/
│   └── api_service.dart
│
├── views/
│   ├── allproduct_screen.dart
│   ├── cart_screen.dart
│   └── product_detail_screen.dart
│
└── main.dart
```

## Projeyi Çalıştırma Adımları

### 1. Geliştirme Ortamının Hazırlanması

Öncelikle Visual Studio Code uygulamasını açın.

Geliştirme sürecini kolaylaştırmak için aşağıdaki eklentilerin kurulması önerilir:

- **Flutter:** Flutter projelerinin geliştirilmesi, çalıştırılması ve hata ayıklanması için kullanılır.
- **Dart:** Dart diline ait kod tamamlama, analiz ve geliştirme desteği sağlar.
- **Flutter Widget Snippets (İsteğe Bağlı):** Flutter widget yapılarını daha hızlı oluşturmak için kullanılabilir.

### 2. Uygulamanın Çalıştırılması

Visual Studio Code içerisinde `lib/main.dart` dosyasını açın.

Uygulamayı çalıştırmak için üst kısımdaki **Run and Debug** seçeneğini kullanabilir veya `F5` tuşuna basabilirsiniz.

Uygulamanın görüntülenebilmesi için aşağıdaki iki yöntemden biri tercih edilebilir.

#### Yöntem 1: Android Emülatör Kullanımı

1. Android Studio uygulamasını indirin ve kurun.
2. Android Studio içerisinden Device Manager bölümüne girin.
3. Create Virtual Device seçeneği ile yeni bir sanal cihaz oluşturun.
4. İstediğiniz Android cihaz modelini ve işletim sistemi sürümünü seçerek emülatörü oluşturun.
5. Oluşturduğunuz emülatörü başlatın.
6. Visual Studio Code üzerinden çalışan cihazı seçin.
7. `main.dart` dosyasını Run and Debug ile çalıştırın.

Bu işlem sonucunda uygulama oluşturduğunuz sanal Android cihaz üzerinde açılacaktır.

#### Yöntem 2: Fiziksel Android Cihaz Kullanımı

Uygulamayı doğrudan kendi Android telefonunuzda çalıştırmak için aşağıdaki adımları takip edin:

1. Telefonunuzun Ayarlar bölümünden Telefon Hakkında kısmına girin.
2. Yapım Numarası (Build Number) seçeneğine art arda 7 kez dokunarak Geliştirici Seçeneklerini aktif edin.
3. Ayarlar içerisinden Geliştirici Seçenekleri bölümüne girin.
4. USB Hata Ayıklama (USB Debugging) seçeneğini aktif edin.
5. Telefonunuzu USB kablosu aracılığıyla bilgisayarınıza bağlayın.
6. Telefon ekranında bilgisayara izin verilmesini isteyen bir uyarı çıkarsa izin verin.
7. Visual Studio Code içerisinden bağlı telefonunuzu hedef cihaz olarak seçin.
8. `main.dart` dosyasını Run and Debug ile çalıştırın.

**Not:** Telefonun bilgisayar tarafından tanınmaması durumunda cihazınıza uygun USB sürücüsünün kurulması gerekebilir. Ayrıca bazı cihazlarda USB bağlantı modu veya ek izinler gerekebilir.

Fiziksel cihaz bağlantısı ve geliştirici seçenekleri hakkında detaylı bilgi için:

- [Flutter - Android Geliştirme Ortamı ve Cihaz Bağlantısı](https://docs.flutter.dev/platform-integration/android/setup)
- [Android - Geliştirici Seçeneklerini ve USB Hata Ayıklamayı Etkinleştirme](https://developer.android.com/studio/debug/dev-options)

### 3. Cihaz Bağlantısını Kontrol Etme

Visual Studio Code içerisinden cihazınız görünmüyorsa terminal üzerinden aşağıdaki komutu çalıştırabilirsiniz:

```bash
flutter devices
```

Bu komut, Flutter tarafından algılanan emülatörleri ve fiziksel cihazları listeler.

Bağlı cihazınız listede görünüyorsa uygulamayı çalıştırmaya devam edebilirsiniz.

## Projenin Amacı

Bu projenin temel amacı Flutter ile mobil uygulama geliştirme sürecinde pratik kazanmaktır. API entegrasyonu, veri yönetimi, arama işlemleri, ürün listeleme, sepet yönetimi ve sayfalar arası gezinme gibi temel mobil uygulama geliştirme konularının uygulanması hedeflenmiştir.