import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import '../models/province.dart';

/// Türkiye il/ilçe API servisi
class ProvincesApiService {
  static const String baseUrl = 'https://turkiyeapi.dev/api';

  /// Tüm illeri getir
  Future<List<Province>> getAllProvinces() async {
    try {
      final response = await http.get(Uri.parse('$baseUrl/v1/provinces'));

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        final provincesData = data['data'] as List;
        return provincesData.map((json) => Province.fromJson(json)).toList();
      } else {
        throw Exception('İller yüklenemedi: ${response.statusCode}');
      }
    } catch (e) {
      debugPrint('İl verisi yüklenirken hata: $e');
      // Hata durumunda yerel veri döndür
      return _getLocalProvinces();
    }
  }

  /// Belirli bir ili getir
  Future<Province?> getProvinceById(int id) async {
    try {
      final response = await http.get(Uri.parse('$baseUrl/v1/provinces/$id'));

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        return Province.fromJson(data['data']);
      }
      return null;
    } catch (e) {
      debugPrint('İl detayı yüklenirken hata: $e');
      return null;
    }
  }

  /// İle ait ilçeleri getir
  Future<List<dynamic>> getDistrictsByProvinceId(int provinceId) async {
    try {
      final response = await http.get(
        Uri.parse('$baseUrl/v1/provinces/$provinceId/districts'),
      );

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        return data['data'] as List;
      }
      return [];
    } catch (e) {
      debugPrint('İlçeler yüklenirken hata: $e');
      return [];
    }
  }

  /// Yerel yedek il verileri (API erişilemezse)
  List<Province> _getLocalProvinces() {
    return [
      Province(id: 1, name: 'Adana', latitude: 37.0, longitude: 35.3213),
      Province(id: 2, name: 'Adıyaman', latitude: 37.7648, longitude: 38.2786),
      Province(
        id: 3,
        name: 'Afyonkarahisar',
        latitude: 38.7507,
        longitude: 30.5567,
      ),
      Province(id: 4, name: 'Ağrı', latitude: 39.7191, longitude: 43.0503),
      Province(id: 5, name: 'Amasya', latitude: 40.6499, longitude: 35.8353),
      Province(id: 6, name: 'Ankara', latitude: 39.9334, longitude: 32.8597),
      Province(id: 7, name: 'Antalya', latitude: 36.8969, longitude: 30.7133),
      Province(id: 8, name: 'Artvin', latitude: 41.1828, longitude: 41.8183),
      Province(id: 9, name: 'Aydın', latitude: 37.8560, longitude: 27.8416),
      Province(
        id: 10,
        name: 'Balıkesir',
        latitude: 39.6484,
        longitude: 27.8826,
      ),
      Province(id: 11, name: 'Bilecik', latitude: 40.0567, longitude: 30.0665),
      Province(id: 12, name: 'Bingöl', latitude: 39.0626, longitude: 40.7696),
      Province(id: 13, name: 'Bitlis', latitude: 38.3938, longitude: 42.1232),
      Province(id: 14, name: 'Bolu', latitude: 40.5760, longitude: 31.5788),
      Province(id: 15, name: 'Burdur', latitude: 37.4613, longitude: 30.0665),
      Province(id: 16, name: 'Bursa', latitude: 40.1885, longitude: 29.0610),
      Province(
        id: 17,
        name: 'Çanakkale',
        latitude: 40.1553,
        longitude: 26.4142,
      ),
      Province(id: 18, name: 'Çankırı', latitude: 40.6013, longitude: 33.6134),
      Province(id: 19, name: 'Çorum', latitude: 40.5506, longitude: 34.9556),
      Province(id: 20, name: 'Denizli', latitude: 37.7765, longitude: 29.0864),
      Province(
        id: 21,
        name: 'Diyarbakır',
        latitude: 37.9144,
        longitude: 40.2306,
      ),
      Province(id: 22, name: 'Edirne', latitude: 41.6818, longitude: 26.5623),
      Province(id: 23, name: 'Elazığ', latitude: 38.6810, longitude: 39.2264),
      Province(id: 24, name: 'Erzincan', latitude: 39.7500, longitude: 39.5000),
      Province(id: 25, name: 'Erzurum', latitude: 39.9000, longitude: 41.2700),
      Province(
        id: 26,
        name: 'Eskişehir',
        latitude: 39.7767,
        longitude: 30.5206,
      ),
      Province(
        id: 27,
        name: 'Gaziantep',
        latitude: 37.0662,
        longitude: 37.3833,
      ),
      Province(id: 28, name: 'Giresun', latitude: 40.9128, longitude: 38.3895),
      Province(
        id: 29,
        name: 'Gümüşhane',
        latitude: 40.4386,
        longitude: 39.5086,
      ),
      Province(id: 30, name: 'Hakkari', latitude: 37.5833, longitude: 43.7333),
      Province(id: 31, name: 'Hatay', latitude: 36.4018, longitude: 36.3498),
      Province(id: 32, name: 'Isparta', latitude: 37.7648, longitude: 30.5566),
      Province(id: 33, name: 'Mersin', latitude: 36.8121, longitude: 34.6415),
      Province(id: 34, name: 'İstanbul', latitude: 41.0082, longitude: 28.9784),
      Province(id: 35, name: 'İzmir', latitude: 38.4237, longitude: 27.1428),
      Province(id: 36, name: 'Kars', latitude: 40.6167, longitude: 43.1000),
      Province(
        id: 37,
        name: 'Kastamonu',
        latitude: 41.3887,
        longitude: 33.7827,
      ),
      Province(id: 38, name: 'Kayseri', latitude: 38.7312, longitude: 35.4787),
      Province(
        id: 39,
        name: 'Kırklareli',
        latitude: 41.7333,
        longitude: 27.2167,
      ),
      Province(id: 40, name: 'Kırşehir', latitude: 39.1425, longitude: 34.1709),
      Province(id: 41, name: 'Kocaeli', latitude: 40.8533, longitude: 29.8815),
      Province(id: 42, name: 'Konya', latitude: 37.8667, longitude: 32.4833),
      Province(id: 43, name: 'Kütahya', latitude: 39.4242, longitude: 29.9833),
      Province(id: 44, name: 'Malatya', latitude: 38.3552, longitude: 38.3095),
      Province(id: 45, name: 'Manisa', latitude: 38.6191, longitude: 27.4289),
      Province(
        id: 46,
        name: 'Kahramanmaraş',
        latitude: 37.5858,
        longitude: 36.9371,
      ),
      Province(id: 47, name: 'Mardin', latitude: 37.3212, longitude: 40.7245),
      Province(id: 48, name: 'Muğla', latitude: 37.2153, longitude: 28.3636),
      Province(id: 49, name: 'Muş', latitude: 38.9462, longitude: 41.7539),
      Province(id: 50, name: 'Nevşehir', latitude: 38.6939, longitude: 34.6857),
      Province(id: 51, name: 'Niğde', latitude: 37.9667, longitude: 34.6833),
      Province(id: 52, name: 'Ordu', latitude: 40.9839, longitude: 37.8764),
      Province(id: 53, name: 'Rize', latitude: 41.0201, longitude: 40.5234),
      Province(id: 54, name: 'Sakarya', latitude: 40.6940, longitude: 30.4358),
      Province(id: 55, name: 'Samsun', latitude: 41.2867, longitude: 36.3300),
      Province(id: 56, name: 'Siirt', latitude: 37.9333, longitude: 41.9500),
      Province(id: 57, name: 'Sinop', latitude: 42.0231, longitude: 35.1531),
      Province(id: 58, name: 'Sivas', latitude: 39.7477, longitude: 37.0179),
      Province(id: 59, name: 'Tekirdağ', latitude: 40.9833, longitude: 27.5167),
      Province(id: 60, name: 'Tokat', latitude: 40.3167, longitude: 36.5500),
      Province(id: 61, name: 'Trabzon', latitude: 41.0015, longitude: 39.7178),
      Province(id: 62, name: 'Tunceli', latitude: 39.3074, longitude: 39.4388),
      Province(
        id: 63,
        name: 'Şanlıurfa',
        latitude: 37.1591,
        longitude: 38.7969,
      ),
      Province(id: 64, name: 'Uşak', latitude: 38.6823, longitude: 29.4082),
      Province(id: 65, name: 'Van', latitude: 38.4891, longitude: 43.4089),
      Province(id: 66, name: 'Yozgat', latitude: 39.8181, longitude: 34.8147),
      Province(
        id: 67,
        name: 'Zonguldak',
        latitude: 41.4564,
        longitude: 31.7987,
      ),
      Province(id: 68, name: 'Aksaray', latitude: 38.3687, longitude: 34.0370),
      Province(id: 69, name: 'Bayburt', latitude: 40.2552, longitude: 40.2249),
      Province(id: 70, name: 'Karaman', latitude: 37.1759, longitude: 33.2287),
      Province(
        id: 71,
        name: 'Kırıkkale',
        latitude: 39.8468,
        longitude: 33.5153,
      ),
      Province(id: 72, name: 'Batman', latitude: 37.8812, longitude: 41.1351),
      Province(id: 73, name: 'Şırnak', latitude: 37.4187, longitude: 42.4918),
      Province(id: 74, name: 'Bartın', latitude: 41.5811, longitude: 32.4610),
      Province(id: 75, name: 'Ardahan', latitude: 41.1105, longitude: 42.7022),
      Province(id: 76, name: 'Iğdır', latitude: 39.8880, longitude: 44.0048),
      Province(id: 77, name: 'Yalova', latitude: 40.6500, longitude: 29.2667),
      Province(id: 78, name: 'Karabük', latitude: 41.2061, longitude: 32.6204),
      Province(id: 79, name: 'Kilis', latitude: 36.7184, longitude: 37.1212),
      Province(id: 80, name: 'Osmaniye', latitude: 37.2130, longitude: 36.1763),
      Province(id: 81, name: 'Düzce', latitude: 40.8438, longitude: 31.1565),
    ];
  }
}
