# 🔑 API Konfigürasyon Rehberi

Uygulamanızın harita özelliklerini tam olarak kullanabilmesi için 2 API key'e ihtiyacınız var:

## 1. 🗺️ Google Maps API (ZORUNLU)

Google Maps olmadan harita çalışmaz!

### Adımlar:
1. [Google Cloud Console](https://console.cloud.google.com/)'a gidin
2. Yeni bir proje oluşturun veya mevcut projeyi seçin
3. **API & Services** > **Library**'e gidin
4. **Maps SDK for Android** araması yapın ve aktif edin
5. **Credentials** > **Create Credentials** > **API Key**
6. Oluşan API Key'i kopyalayın

### Dosyaya Ekleme:
📁 **android/app/src/main/AndroidManifest.xml**

38. satırı bulun:
```xml
android:value="YOUR_API_KEY_HERE"
```

Şununla değiştirin:
```xml
android:value="AIzaSyAbc123YourRealKeyHere"
```

### Örnek:
```xml
<meta-data
    android:name="com.google.android.geo.API_KEY"
    android:value="AIzaSyDx7h1234567890abcdefGhIjKlMnOpQrS" />
```

---

## 2. 🌍 Geoapify API (OPSİYONEL - Ama Tavsiye Edilir)

Gerçek turistik yerlerI görmek için!

### Neden Gerekli?
- Gerçek dünyadan turistik yerler, müzeler, tarihi binalar
- Yerel JSON verilerine ek olarak
- API olmadan sadece 4 şehrin (İstanbul, Antalya, İzmir, Kapadokya) verileri var

### Adımlar:
1. [Geoapify.com](https://www.geoapify.com/)'a gidin
2. **Sign Up** ile ücretsiz hesap oluşturun
3. **API Keys** bölümünden key'inizi alın
4. **Free tier**: Günde 3,000 istek (yeterli!)

### Dosyaya Ekleme:
📁 **lib/services/geoapify_service.dart**

8. satırı bulun:
```dart
static const String apiKey = 'YOUR_GEOAPIFY_API_KEY';
```

Şununla değiştirin:
```dart
static const String apiKey = 'abc123yourActualKeyHere';
```

### Örnek:
```dart
static const String apiKey = '1a2b3c4d5e6f7g8h9i0j1k2l3m4n5o6p';
```

---

## ✅ Test Etme

### Google Maps Testi:
```bash
flutter run
```
- Harita görünüyorsa ✅ BAŞARILI
- Boş gri ekran görünüyorsa ❌ API key yanlış

### Geoapify Testi:
1. Uygulamayı çalıştır
2. Haritada bir il seç (örn: Ankara, Bursa)
3. Eğer turistik yerler yüklendiyse ✅ BAŞARILI
4. Sadece "Yerel JSON verisi yüklendi" yazısı varsa ❌ API key eksik veya yanlış

---

## 🆓 Ücretsiz Limitler

| API | Ücretsiz Limit | Yeterli mi? |
|-----|---------------|-------------|
| **Google Maps** | $200/ay kredi | ✅ Evet (küçük projeler için) |
| **Geoapify** | 3,000 istek/gün | ✅ Evet |

💡 **Not**: Development için her ikisi de tamamen ücretsiz!

---

## 🔒 Güvenlik Önerileri

### Google Maps API Key'i Kısıtlama:
1. Google Cloud Console > **Credentials**
2. API Key'inize tıklayın
3. **Application restrictions** > **Android apps**
4. Package name ekleyin: `com.example.turkiye_turizm_rehberi`
5. SHA-1 fingerprint ekleyin

SHA-1 almak için:
```bash
keytool -list -v -keystore ~/.android/debug.keystore -alias androiddebugkey -storepass android -keypass android
```

### Geoapify:
- Geoapify otomatik olarak domain/IP kısıtlaması yapar
- Ek kısıtlamaya gerek yok

---

## ❓ Sorun Giderme

### "Google Maps görünmüyor"
1. ✅ API key doğru yapıştırıldı mı?
2. ✅ Manifest dosyası kaydedildi mi?
3. ✅ `flutter clean` yapıldı mı?
4. ✅ Uygulama yeniden build edildi mi?
5. ✅ Maps SDK for Android aktif mi?

### "Turistik yerler gelmiyor"
1. ✅ İnternet bağlantısı var mı?
2. ✅ Geoapify key doğru mu?
3. ✅ İl seçimi yapıldı mı?
4. ✅ Consolda hata mesajı var mı?

---

## 📞 Yardım

Sorun yaşıyorsanız:
1. Console logları kontrol edin
2. API Key'leri tekrar kontrol edin
3. `flutter clean && flutter pub get` çalıştırın
4. Uygulamayı tamamen kapatıp yeniden açın

**Başarılar! 🎉**
