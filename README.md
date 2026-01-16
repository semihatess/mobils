# Türkiye Turizm Rehberi 🇹🇷
**youtube link:**https://youtu.be/xQxBzl4a4nA
Bu mobil uygulama, Flutter ve Dart kullanılarak geliştirilmiş bir Türkiye turizm rehberi uygulamasıdır.

## 📱 Proje Amacı

Türkiye'deki şehirleri ve bu şehirlere ait turistik yerleri harita tabanlı olarak kullanıcıya sunan bir turizm rehberi oluşturmaktır. Uygulama, kullanıcıların şehirleri keşfetmesini, turistik noktaları harita üzerinde görmesini ve favori yerlerini kaydedebilmesini sağlar.

## ✨ Özellikler

- **Şehir Listesi**: Türkiye'nin önemli şehirlerini görüntüleme ve arama
- **Kategori Bazlı Gezilecek Yerler**: 
  - Tarihi Yerler
  - Doğal Güzellikler
  - Aktiviteler
  - Yöresel Lezzetler
- **Harita Görünümü**: Tüm turistik yerleri harita üzerinde görüntüleme
- **Favori Sistemi**: Beğenilen yerleri favorilere ekleme
- **Detaylı Bilgi**: Her turistik yer için açıklama, aktiviteler ve konum bilgisi

## 🏗️ Uygulama Yapısı

Uygulama Material Design prensiplerine uygun olarak tasarlanmıştır ve aşağıdaki sayfaları içerir:

### Ekranlar

1. **Splash Ekranı**: Uygulama açılış ekranı
2. **Ana Sayfa**: Şehirlerin listelendiği ve arama yapılabildiği sayfa
3. **Şehir Detay Sayfası**: Şehir hakkında bilgi ve kategori listesi
4. **Turistik Yerler Listesi**: Kategoriye göre filtrelenmiş yerler
5. **Turistik Yer Detay Sayfası**: Yer hakkında detaylı bilgi, fotoğraf slider ve harita
6. **Harita Sayfası**: Tüm turistik yerlerin işaretlendiği interaktif harita
7. **Favoriler Sayfası**: Favori olarak işaretlenen yerler
8. **Hakkında Sayfası**: Uygulama bilgileri

## 🛠️ Kullanılan Teknolojiler

- **Framework**: Flutter
- **Dil**: Dart
- **Harita**: Google Maps Flutter
- **Veri Saklama**: SharedPreferences
- **Veri Kaynağı**: Local JSON

## 📦 Bağımlılıklar

```yaml
dependencies:
  flutter:
    sdk: flutter
  cupertino_icons: ^1.0.8
  google_maps_flutter: ^2.5.0
  shared_preferences: ^2.2.2
```

## 🚀 Kurulum

1. Flutter'ın sisteminizde kurulu olduğundan emin olun
2. Projeyi klonlayın veya indirin
3. Proje dizinine gidin:
```bash
cd turkiye_turizm_rehberi
```

4. Bağımlılıkları yükleyin:
```bash
flutter pub get
```

5. Google Maps API anahtarınızı ekleyin:
   - `android/app/src/main/AndroidManifest.xml` dosyasında `YOUR_API_KEY_HERE` yerine API anahtarınızı yazın

6. Uygulamayı çalıştırın:
```bash
flutter run
```

## 📂 Proje Yapısı

```
lib/
├── models/
│   ├── city.dart           # Şehir model sınıfı
│   └── place.dart          # Turistik yer model sınıfı
├── services/
│   ├── data_service.dart   # Veri yükleme servisi
│   └── favorites_service.dart  # Favori yönetim servisi
├── screens/
│   ├── splash_screen.dart
│   ├── home_page.dart
│   ├── cities_list_page.dart
│   ├── city_detail_page.dart
│   ├── places_list_page.dart
│   ├── place_detail_page.dart
│   ├── map_page.dart
│   ├── favorites_page.dart
│   └── about_page.dart
└── main.dart

assets/
├── data/
│   └── cities_data.json    # Şehir ve turistik yer verileri
└── images/                 # Görsel dosyaları (placeholder)
```

## 📊 Veri Yapısı

Veriler `assets/data/cities_data.json` dosyasında tutulmaktadır. Her şehir için:
- Şehir adı ve açıklaması
- Koordinatlar (latitude, longitude)
- Turistik yerler listesi
  - Yer adı ve açıklaması
  - Kategori
  - Koordinatlar
  - Fotoğraflar
  - Yapılabilecek aktiviteler

## 🎓 Ders Bilgisi

Bu proje **Mobil Programlama** dersi kapsamında geliştirilmiştir.

## 📝 Önemli Notlar

### Google Maps API

Harita özelliğini kullanabilmek için:
1. [Google Cloud Console](https://console.cloud.google.com/) üzerinden bir proje oluşturun
2. Maps SDK for Android'i etkinleştirin
3. API anahtarı oluşturun
4. AndroidManifest.xml dosyasına API anahtarınızı ekleyin

### Kategoriler

Uygulama şu kategorileri desteklemektedir:
- 🏛️ **Tarihi Yerler**: Müzeler, antik kentler, tarihi yapılar
- 🌿 **Doğal Güzellikler**: Plajlar, şelaleler, vadiler
- 🎯 **Aktiviteler**: Eğlence merkezleri, sporlar, turlar
- 🍽️ **Yöresel Lezzetler**: Yerel yemekler ve restoranlar

## 🔄 Veri Ekleme

Yeni şehir veya turistik yer eklemek için `assets/data/cities_data.json` dosyasını düzenleyebilirsiniz. JSON formatına uygun olarak yeni veriler ekleyin.

## 🎨 Tasarım

Uygulama, Türk bayrağını temsil eden kırmızı-beyaz renk paletini kullanmaktadır:
- Ana renk: Kırmızı (#C62828)
- Vurgu rengi: Beyaz
- Gradient efektleri
- Modern Material Design 3

## 🖼️ Görsel Placeholder'lar

Şu anda uygulama, görseller için renkli gradient placeholder'lar kullanmaktadır. Gerçek görselleri eklemek için:
1. `assets/images/` klasörüne resim dosyalarını ekleyin
2. JSON dosyasındaki görsel isimlerinin dosya isimleriyle eşleştiğinden emin olun

## 📱 Test Edilen Cihazlar

- Android emulator
- (Test edildiğinde buraya fiziksel cihaz bilgileri eklenebilir)

## 🚧 Geliştirme Potansiyeli

- Gerçek görsellerin eklenmesi
- Daha fazla şehir ve turistik yer
- Kullanıcı değerlendirmeleri
- Rota planlama özelliği
- Çevrimdışı harita desteği
- Çoklu dil desteği

## 📄 Lisans

Bu proje eğitim amaçlı geliştirilmiştir.

---

**Geliştirme Yılı**: 2026  
**Ders**: Mobil Programlama
