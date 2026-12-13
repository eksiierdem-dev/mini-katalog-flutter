# Mini Katalog Uygulaması — Erdem Ekşi

## Proje Adı
**Mini Katalog Uygulaması (`mini_katalog`)**

## Kısa Açıklama
Mobil Uygulama Geliştirme (Flutter) eğitim yönergesi kapsamında, harici üçüncü parti paket kullanılmadan yalnızca Flutter'ın yerleşik Material Design bileşenleri (`material_ui` / `material.dart`) ve **`dart:convert`** kütüphanesiyle geliştirilmiş ürün katalog uygulamasıdır.  

Uygulama; **Keşfet (Ana Sayfa)**, **Ürün Listesi (`GridView`)**, **Canlı Arama ve Kategori Filtreleme**, **Ürün Detayı (Route Arguments)** ve **Sepet Yönetimi (`ListView.builder` + Boş Sepet Durumu)** ekranlarını içerir. Veriler eğitim yönergesindeki `wantapi.com` şemasına uygun JSON simülasyonu (`assets/data/products.json`) ve yerel görsel asset'leri (`assets/images/`) üzerinden yüklenir.

---

## Kullanılan Flutter Sürümü
* **Flutter SDK:** `3.50.3` (channel `stable`)
* **Dart SDK:** `3.14.3`
* **Paket Yaklaşımı:** Ekstra dış paket kullanılmamıştır (`flutter/material.dart` varsayılan Material Design bileşenleri).

---

## Özellikler
* **Veri Modeli & JSON Simülasyonu (`lib/models/product.dart`, `lib/data/product_repository.dart`):**
  * `Product.fromJson` / `Product.toJson` dönüşümleri
  * `rootBundle.loadString('assets/data/products.json')` ile 20 ürünü yükleme
  * `Image.asset` ile banner ve ürün görsellerini yerel asset'lerden gösterme
* **Keşfet & Ürün Listesi (`lib/screens/discover_screen.dart`):**
  * Banner alanı (`assets/images/banner.png`)
  * Anlık metin arama (`Search products`) ve kategori chipleri (`Tümü`, `iPhone`, `Mac`, `iPad`, `Watch & Vision`, `Audio`)
  * `GridView` (`SliverGrid`) kart tasarımı ve hızlı sepete ekleme
* **Navigasyon & Ürün Detayı (`lib/screens/product_detail_screen.dart`):**
  * Named Routes (`Navigator.pushNamed` / `Navigator.pop`) ve Route Arguments ile veri aktarımı
  * Ürün açıklaması (`Description`), teknik özellik kartları (`Specifications`) ve `Add to Cart` butonu
* **Sepet Yönetimi (`lib/screens/cart_screen.dart`):**
  * Boş sepet ekranı (`Your cart is empty`)
  * Dolu sepet ekranında `ListView.builder` ile adet artırma, azaltma, silme ve toplam tutar hesaplama

---

## Proje Klasör Yapısı
```text
mini-katalog-flutter/
├── assets/
│   ├── data/
│   │   └── products.json
│   └── images/
│       ├── banner.png
│       └── ... (20 ürün görseli)
├── lib/
│   ├── data/
│   │   └── product_repository.dart
│   ├── models/
│   │   └── product.dart
│   ├── screens/
│   │   ├── cart_screen.dart
│   │   ├── discover_screen.dart
│   │   └── product_detail_screen.dart
│   └── main.dart
├── screenshots/
├── test/
│   └── widget_test.dart
├── pubspec.yaml
└── README.md
```

---

## Çalıştırma Adımları

1. **Projeyi indirin ve klasöre girin:**
   ```bash
   git clone <repo-url>
   cd mini-katalog-flutter
   ```

2. **Bağımlılıkları yükleyin:**
   ```bash
   flutter pub get
   ```

3. **Testleri ve kod analizini çalıştırın:**
   ```bash
   flutter analyze
   flutter test
   ```

4. **Uygulamayı çalıştırın (Android Emulator, fiziksel cihaz veya Chrome):**
   ```bash
   flutter run
   ```

---

## Ekran Görüntüleri
Uygulamaya ait **Ana Sayfa – Ürün Listesi – Ürün Detayı – Sepet** ekran görüntüleri `screenshots/` klasöründe yer almaktadır:

| Ana Sayfa (Keşfet) | Filtreli Ürün Listesi | Ürün Detayı | Sepet (Dolu) | Boş Sepet |
| :---: | :---: | :---: | :---: | :---: |
| ![Ana Sayfa](screenshots/1_ana_sayfa_discover.png) | ![Ürün Listesi](screenshots/2_urun_listesi_filtreli.png) | ![Ürün Detayı](screenshots/3_urun_detayi.png) | ![Sepet](screenshots/4_sepet_ekrani.png) | ![Boş Sepet](screenshots/5_bos_sepet.png) |
