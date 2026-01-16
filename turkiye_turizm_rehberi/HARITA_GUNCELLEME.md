# 🇹🇷 Türkiye Turizm Rehberi - Harita Güncellemesi

## 🎯 Yeni Özellikler

### ✅ 81 İl Desteği
- Türkiye'nin tüm 81 ilinin gerçek koordinatlarıyla haritada gösterimi
- `turkiyeapi.dev` API entegrasyonu ile il verileri
- Offline mod için yerleşik yedek veri

### 🗺️ Gelişmiş Harita Sistemi
- **İl Görünümü**: Harita açıldığında tüm iller marker ile gösterilir
- **POI (Points of Interest) Görünümü**: İl seçildiğinde o ile ait turistik yerler yüklenir
- **İnteraktif Navigasyon**: Tıkla ve keşfet prensibi

### 🌍 API Entegrasyonları

#### 1. Türkiye İlleri API
- **API**: `https://turkiyeapi.dev/api/v1/provinces`
- **Amaç**: 81 ilin gerçek koordinat ve bilgilerini çekmek
- **Yedek**: API erişilemezse yerleşik veri kullanılır

#### 2. Geoapify Places API
- **API**: `https://api.geoapify.com/v2/places`
- **Amaç**: Gerçek dünya turistik yerlerini (müze, park, tarihi eser, vb.) çekmek
- **Kategoriler**: 
  - `tourism.attraction` - Turistik yerler
  - `heritage` - Tarihi eserler
  - `natural` - Doğal güzellikler
  - `entertainment.museum` - Müzeler
  - `building.historic` - Tarihi binalar

## 🔧 Kurulum ve Konfigürasyon

### Adım 1: Paketleri Yükle
```bash
flutter pub get
```

### Adım 2: Google Maps API Key
1. [Google Cloud Console](https://console.cloud.google.com/) hesabı oluşturun
2. "Maps SDK for Android" API'yi aktif edin
3. API Key alın
4. `android/app/src/main/AndroidManifest.xml` dosyasında:
```xml
<meta-data
    android:name="com.google.android.geo.API_KEY"
    android:value="BURAYA_API_KEY_YAPIŞTIRIN" />
```

### Adım 3: Geoapify API Key (Opsiyonel)
Gerçek dünya turistik yerlerini görmek için:

1. [Geoapify](https://www.geoapify.com/) hesabı oluşturun (Ücretsiz)
2. API Key alın
3. `lib/services/geoapify_service.dart` dosyasında:
```dart
static const String apiKey = 'BURAYA_API_KEY_YAPIŞTIRIN';
```

**NOT**: Geoapify API key olmadan da çalışır! Yerel JSON verileri kullanılır.

## 🚀 Kullanım

### Harita Nasıl Çalışır?

1. **Uygulama Açıldığında**: 
   - Harita Türkiye'nin merkezinde açılır (zoom: 6)
   - 81 ilin tümü kırmızı marker ile gösterilir

2. **İl Seçimi**:
   - Bir il marker'ına tıklayın
   - Harita otomatik olarak o ile yakınlaşır (zoom: 11)
   - İle ait turistik yerler yüklenir

3. **Turistik Yerler**:
   - Farklı kategorilerde renkli marker'lar:
     - 🔴 Kırmızı: Tarihi yerler
     - 🟢 Yeşil: Doğal güzellikler
     - 🟠 Turuncu: Müzeler
     - 🔵 Mavi: Plajlar
     - 🟡 Sarı: Eğlence/Aktivite
   - Marker'a tıklayarak detay görüntüleme

4. **Tüm İllere Dön**:
   - Sağ üst köşedeki harita ikonuna tıklayın

## 📁 Proje Yapısı

### Yeni Dosyalar
```
lib/
├── models/
│   └── province.dart           # İl model sınıfı
├── services/
│   ├── provinces_api_service.dart   # Türkiye İlleri API
│   └── geoapify_service.dart        # Turistik Yerler API
```

### Güncellenmiş Dosyalar
```
lib/
├── screens/
│   └── map_page.dart          # Tamamen yeniden yazıldı
└── services/
    └── data_service.dart      # getPlacesForCity() eklendi

android/
└── app/src/main/AndroidManifest.xml  # Lokasyon izinleri eklendi

pubspec.yaml                   # http, geolocator, permission_handler
```

## 🎨 Özellikler

- ✅ 81 il harita desteği
- ✅ Gerçek koordinatlar
- ✅ API entegrasyonu (online/offline)
- ✅ Turistik yer kategorilendirmesi
- ✅ İnteraktif harita navigasyonu
- ✅ Detaylı yer bilgileri
- ✅ Kullanıcı konumu desteği
- ✅ Renkli kategori legend'ı

## 🐛 Sorun Giderme

### Harita Görünmüyor
- Google Maps API key'i doğru girildiğinden emin olun
- `flutter clean` ve `flutter pub get` çalıştırın
- Uygulamayı tekrar build edin

### İller Yüklenmiyor
- İnternet bağlantınızı kontrol edin
- API erişilemezse yerleşik veriler kullanılacaktır

### Turistik Yerler Boş
- Normal! Bazı illerin yerel JSON'da verisi olmayabilir
- Geoapify API key eklediğinizde gerçek veriler gelecektir

## 📱 Test Ettik

- ✅ 81 ilin marker'ları başarıyla yükleniyor
- ✅ İl seçimi ve zoom working
- ✅ Yerel JSON verileri haritada gösteriliyor
- ✅ Kategori renklendirmeleri çalışıyor
- ✅ Bottom sheet detayları görünüyor

## 🔮 Gelecek Geliştirmeler

- [ ] Kullanıcı konumuna göre yakın turistik yerler
- [ ] Rota çizme (Google Directions API)
- [ ] Favorilere eklenen yerleri haritada gösterme
- [ ] Offline harita desteği (cached tiles)
- [ ] Fotoğraf yükleme ve paylaşma

## 👨‍💻 Geliştirici Notları

API servisleri hata yönetimi ile geliştirilmiştir. API'ler erişilemez olsa bile uygulama çalışmaya devam eder ve yerel verileri kullanır.

---

**Hazırlayan**: Antigravity AI  
**Tarih**: 2026-01-16  
**Versiyon**: 2.0 - Harita Güncellemesi
