# Türkiye Turizm Rehberi - Proje Özeti

## 📋 Proje Bilgileri

**Proje Adı:** Türkiye Turizm Rehberi  
**Geliştirme Platformu:** Flutter  
**Programlama Dili:** Dart  
**Proje Türü:** Mobil Uygulama (Android/iOS)  
**Ders:** Mobil Programlama  
**Yıl:** 2026

## 🎯 Proje Amacı

Bu mobil uygulama, Türkiye'deki şehirleri ve turistik yerleri keşfetmek isteyen kullanıcılar için geliştirilmiş kapsamlı bir turizm rehberidir. Uygulama, harita tabanlı navigasyon, kategori filtreleme ve favori yönetimi gibi özellikler sunarak kullanıcı deneyimini en üst düzeye çıkarır.

## ✅ Tamamlanan Özellikler

### 1. Ekranlar (8 Adet)
- ✅ Splash/Giriş Ekranı
- ✅ Ana Sayfa (Şehir Listesi)
- ✅ Şehir Detay Sayfası
- ✅ Turistik Yerler Listesi
- ✅ Turistik Yer Detay Sayfası
- ✅ Harita Sayfası
- ✅ Favoriler Sayfası
- ✅ Hakkında Sayfası

### 2. Temel Özellikler
- ✅ Bottom Navigation Bar ile sayfa geçişleri
- ✅ Şehir arama fonksiyonu
- ✅ Kategori bazlı filtreleme
- ✅ Favori ekleme/çıkarma
- ✅ Google Maps entegrasyonu
- ✅ Local JSON veri yönetimi
- ✅ SharedPreferences ile veri saklama

### 3. Veri Yapısı
- ✅ 4 şehir (İstanbul, Antalya, İzmir, Kapadokya)
- ✅ Her şehir için 5 turistik yer
- ✅ 4 kategori (Tarihi Yerler, Doğal Güzellikler, Aktiviteler, Yöresel Lezzetler)
- ✅ Koordinat bilgileri
- ✅ Aktivite önerileri

### 4. Tasarım
- ✅ Material Design 3 uyumlu
- ✅ Kırmızı-beyaz renk paleti (Türk bayrağı teması)
- ✅ Gradient efektler
- ✅ Modern card tasarımları
- ✅ Responsive layout

## 📁 Dosya Yapısı

### Models (2 dosya)
- `city.dart` - Şehir model sınıfı
- `place.dart` - Turistik yer model sınıfı

### Services (2 dosya)
- `data_service.dart` - JSON veri yükleme ve yönetim servisi
- `favorites_service.dart` - SharedPreferences ile favori yönetimi

### Screens (9 dosya)
- `splash_screen.dart` - Açılış ekranı
- `home_page.dart` - Bottom navigation yönetimi
- `cities_list_page.dart` - Şehir listesi ve arama
- `city_detail_page.dart` - Şehir detayları ve kategoriler
- `places_list_page.dart` - Turistik yerler listesi
- `place_detail_page.dart` - Yer detayları ve harita
- `map_page.dart` - Tüm yerler için interaktif harita
- `favorites_page.dart` - Favori yerler listesi
- `about_page.dart` - Uygulama hakkında bilgi

### Assets
- `assets/data/cities_data.json` - Tüm veri kaynağı
- `assets/images/` - Görsel placeholder'ları

## 🔧 Kullanılan Teknolojiler ve Paketler

1. **Flutter SDK** - Mobil uygulama framework'ü
2. **Dart** - Programlama dili
3. **google_maps_flutter** (^2.5.0) - Harita entegrasyonu
4. **shared_preferences** (^2.2.2) - Local veri saklama
5. **Material Design 3** - UI/UX tasarım sistemi

## 🎨 Tasarım Prensipleri

- **Renk Paleti:** Kırmızı (#C62828) ve beyaz
- **Tipografi:** Roboto font ailesi
- **Card Radius:** 15px
- **Elevation:** 3-4 (depth efekti için)
- **Gradient:** Linear gradients (görsel zenginlik için)
- **Icons:** Material Icons

## 📊 Veri Kategorileri

### Tarihi Yerler (🏛️)
- Müzeler, antik kentler, tarihi yapılar
- Örnek: Ayasofya, Efes, Topkapı Sarayı

### Doğal Güzellikler (🌿)
- Plajlar, şelaleler, vadiler, doğal oluşumlar
- Örnek: Boğaziçi, Düden Şelalesi, Kapadokya Vadileri

### Aktiviteler (🎯)
- Turlar, sporlar, eğlence merkezleri
- Örnek: Sıcak hava balonu, teleferik, akvaryum

### Yöresel Lezzetler (🍽️)
- Yerel yemekler ve içecekler
- Örnek: Balık ekmek, boyoz, testi kebabı, piyaz

## 🗺️ Harita Özellikleri

- Renkli marker sistemi (kategori bazlı)
- Marker tıklama ile yer bilgisi
- Bottom sheet ile detay önizleme
- Zoom ve pan kontrolleri
- Türkiye merkezi başlangıç konumu
- Legend (kategori göstergesi)

## 💾 Veri Yönetimi

### Data Service
- JSON dosyasından veri okuma
- Şehir ve yer arama
- ID bazlı veri bulma
- Kategori filtreleme

### Favorites Service
- Favori ekleme
- Favori çıkarma
- Favori kontrol etme
- Tüm favorileri listeleme
- Toggle işlevi

## ⚙️ State Management

- **setState** kullanılarak state yönetimi
- Basit ve anlaşılır yapı
- Performans optimizasyonu

## 🚀 Kurulum ve Çalıştırma

1. Flutter'ın kurulu olduğundan emin olun
2. `flutter pub get` ile bağımlılıkları yükleyin
3. Google Maps API anahtarı ekleyin (AndroidManifest.xml)
4. `flutter run` ile uygulamayı çalıştırın

## 📱 Platform Desteği

- ✅ Android
- ✅ iOS (Google Maps API anahtarı gerekli)

## 🔮 Gelecek Geliştirmeler

- Gerçek fotoğrafların eklenmesi
- Daha fazla şehir ve turistik yer
- Kullanıcı değerlendirme sistemi
- Rota planlama
- Çevrimdışı harita
- Çoklu dil desteği (İngilizce, Almanca, vb.)
- Firebase entegrasyonu
- Kullanıcı profili
- Sosyal paylaşım özellikleri

## 📝 Proje İstatistikleri

- **Toplam Ekran:** 8
- **Toplam Model:** 2
- **Toplam Service:** 2
- **Toplam Şehir:** 4
- **Toplam Turistik Yer:** 20
- **Toplam Kategori:** 4
- **Kod Satırı:** ~2000+ satır

## 🎓 Öğrenme Kazanımları

Bu proje ile şu konular öğrenilmiştir:
- Flutter ile mobil uygulama geliştirme
- State management
- Navigation ve routing
- JSON veri işleme
- Google Maps entegrasyonu
- Local storage kullanımı
- Material Design implementasyonu
- Responsive tasarım
- Code organization ve clean architecture

## ✨ Öne Çıkan Özellikler

1. **Tamamen Türkçe** arayüz
2. **Harita tabanlı** gezinti
3. **Kategori filtreleme** sistemi
4. **Favori yönetimi** (offline çalışır)
5. **Detaylı bilgilendirme** (açıklamalar, aktiviteler)
6. **Modern ve şık** tasarım
7. **Kullanıcı dostu** arayüz
8. **Hızlı ve akıcı** performans

## 🏆 Projenin Güçlü Yönleri

- Clean code prensiplerine uygun
- Modüler yapı
- Kolay genişletilebilir
- Bakımı kolay
- İyi dokümante edilmiş
- Responsive tasarım
- Profesyonel görünüm

## 📧 İletişim

Bu proje Mobil Programlama dersi kapsamında geliştirilmiştir.

---

**Son Güncelleme:** 16 Ocak 2026  
**Versiyon:** 1.0.0  
**Durum:** Tamamlandı ✅
