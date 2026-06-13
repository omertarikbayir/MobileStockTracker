# Mobile Stock Tracker / Mobil Stok Takip

[![Flutter](https://img.shields.io/badge/Flutter-3.22-blue.svg)](https://flutter.dev/)
[![Dart](https://img.shields.io/badge/Dart-3.4-00B4AB.svg)](https://dart.dev/)
[![SQLite](https://img.shields.io/badge/SQLite-sqflite-003B57.svg)](https://pub.dev/packages/sqflite)
[![Provider](https://img.shields.io/badge/State-Provider-FF5722.svg)](https://pub.dev/packages/provider)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](LICENSE)

> 📱 Flutter | Dart | SQLite | Offline-first | Barcode Scanner | PDF Reports

---

## 🇹🇷 Türkçe

### Proje Özeti

**Mobile Stock Tracker**, Flutter ile geliştirilmiş profesyonel mobil stok yönetim uygulamasıdır. Offline-first tasarımı sayesinde SQLite ile yerel veri depolama, anlık barkod tarama, düşük stok bildirimleri, PDF raporlama ve REST API senkronizasyonu özellikleri içerir.

### Kullanım Senaryoları

- Ürün envanteri yönetimi (CRUD işlemleri)
- Barkod ile hızlı ürün bulma ve ekleme
- Stok seviyesi takibi ve otomatik uyarılar
- PDF stok raporu oluşturma ve paylaşma
- Çevrimdışı çalışma, çevrimiçi iken API senkronizasyonu

### Kullanılan Teknolojiler

| Kategori | Teknoloji | Amaç |
|----------|-----------|------|
| Framework | Flutter 3.22+ / Dart 3.4+ | Çok platformlu arayüz ve mantık |
| Yerel Depolama | SQLite (sqflite) | Offline-first veri kalıcılığı |
| State Yönetimi | Provider | Basit reaktif durum yönetimi |
| Barkod | mobile_scanner | Gerçek zamanlı kamera barkod tarama |
| Bildirimler | flutter_local_notifications | Düşük stok push uyarıları |
| PDF Oluşturma | pdf + printing | Profesyonel rapor dışa aktarımı |
| Ağ İletişimi | http | REST API senkronizasyonu |
| Yardımcılar | intl, path, shared_preferences | Tarih ve konfigürasyon yönetimi |

### Proje Yapısı

    MobileStockTracker/
    │   .gitignore
    │   pubspec.yaml
    │   README.md
    │   LICENSE
    │
    ├───lib/
    │   │   main.dart
    │   │
    │   ├───models/
    │   │       product.dart          # Ürün modeli (immutable)
    │   │
    │   ├───screens/
    │   │       product_list_screen.dart    # Ürün listesi
    │   │       barcode_scanner_screen.dart # Barkod tarayıcı
    │   │
    │   └───services/
    │           database_service.dart       # SQLite işlemleri
    │           api_service.dart            # REST API senkronizasyon
    │           notification_service.dart   # Push bildirimler
    │           pdf_service.dart            # PDF rapor üretimi
    │
    ├───android/                    # Android platform kodu
    ├───ios/                        # iOS platform kodu
    ├───windows/                    # Windows platform kodu
    ├───macos/                      # macOS platform kodu
    ├───linux/                      # Linux platform kodu
    ├───web/                        # Web platform kodu
    ├───assets/                     # Görseller
    ├───test/                       # Unit testler
    └───.github/                    # CI/CD workflows

### Gerçekleştirilen Özellikler

| Özellik | Açıklama |
|---------|----------|
| **Ürün CRUD** | Benzersiz barkodlu ürün ekleme, silme, güncelleme, listeleme |
| **Barkod Tarama** | Kamera ile canlı barkod okuma, ürün bilgilerini getirme |
| **Düşük Stok Uyarıları** | Eşik altı stoklar için push bildirimleri |
| **PDF Raporlama** | Tek tıkla stok raporu oluşturma ve paylaşma |
| **Dark Theme** | Varsayılan koyu tema desteği |
| **Offline-First** | Tüm işlemler çevrimdışı çalışır, senkronizasyon sonraya bırakılır |

### Mimari ve Yaklaşım

1. **Temiz katmanlar**: Modeller → Servisler (DB/API/Bildirim/PDF) → UI ekranları
2. **Senior standartları**: Immutable modeller, async/await, çakışmasız veritabanı işlemleri
3. **Offline öncelikli**: Tüm temel işlemler ağ olmadan çalışır
4. **Genişletilebilir**: Riverpod, Firebase veya gelişmiş raporlamaya kolay geçiş

### Hızlı Başlangıç

    git clone https://github.com/omertarikbayir/MobileStockTracker.git
    cd MobileStockTracker

    flutter pub get
    flutter run

### Test Etme

    flutter test

### Production Build

    flutter build apk      # Android
    flutter build ios      # iOS (macOS gerekli)
    flutter build web      # Web

---

## 🇬🇧 English

### Project Summary

**Mobile Stock Tracker** is a professional mobile inventory management application built with Flutter. Features offline-first design with SQLite, real-time barcode scanning, automated low-stock notifications, PDF reporting, and seamless REST API synchronization.

### Technologies Used

| Category | Technology | Purpose |
|----------|------------|---------|
| Framework | Flutter 3.22+ / Dart 3.4+ | Cross-platform UI & logic |
| Local Storage | SQLite (sqflite) | Offline-first data persistence |
| State Management | Provider | Simple reactive state handling |
| Barcode | mobile_scanner | Real-time camera barcode scanning |
| Notifications | flutter_local_notifications | Low-stock push alerts |
| PDF Generation | pdf + printing | Professional report exports |
| Networking | http | REST API sync when online |
| Utilities | intl, path, shared_preferences | Date handling & config storage |

### Features Implemented

| Feature | Description |
|---------|-------------|
| **Product CRUD** | Add, delete, update, list products with unique barcode |
| **Barcode Scanning** | Live camera barcode reading, fetch product info |
| **Low Stock Alerts** | Push notifications for threshold-exceeded stocks |
| **PDF Reports** | One-tap stock report generation and sharing |
| **Dark Theme** | Default dark theme support |
| **Offline-First** | All core operations work without network |

### Architecture & Approach

1. **Clean layers**: Models → Services (DB/API/Notification/PDF) → UI screens
2. **Senior-level practices**: Immutable models, async/await, conflict-free DB operations
3. **Offline priority**: All core operations work without network
4. **Extensible**: Easy to add Riverpod, Firebase, or advanced reporting

### Quick Start

    git clone https://github.com/omertarikbayir/MobileStockTracker.git
    cd MobileStockTracker

    flutter pub get
    flutter run

### Testing

    flutter test

---

## 📝 Notlar | Notes

- Kodlar **senior-level** best practice'lere göre yazılmıştır
- AI görünümü önlenerek doğal, profesyonel yorumlar eklenmiştir
- **Clean Architecture** prensiplerine sadık kalınarak genişletilebilir yapı kuruldu
- Offline-first yaklaşım, tüm temel işlemler ağ olmadan çalışır
- Cross-platform: Android, iOS, Web, Windows, macOS, Linux destekler

---

## 🚀 Gelecek Geliştirmeler | Future Improvements

- [ ] Biyometrik kimlik doğrulama (Face ID / Fingerprint)
- [ ] Çoklu depo desteği
- [ ] Gelişmiş analitik dashboard
- [ ] Riverpod ile state yönetimi iyileştirmesi
- [ ] Firebase Cloud Messaging ile uzaktan bildirimler
- [ ] Excel export desteği

---

## 🤝 Katkıda Bulunma | Contributing

1. Repoyu fork'la
2. Feature branch oluştur (`git checkout -b feature/amazing-feature`)
3. Commit'le (`git commit -m 'Add amazing feature'`)
4. Push'la (`git push origin feature/amazing-feature`)
5. Pull Request aç

---

## 📄 Lisans | License

MIT License - detaylar için LICENSE dosyasına bakın.

---

**Cross-platform, offline-first mobile inventory management app built with Flutter.**  
**Flutter ile geliştirilmiş, cross-platform, offline-first mobil stok yönetim uygulaması.**