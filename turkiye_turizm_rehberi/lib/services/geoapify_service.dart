import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;

/// Geoapify Places API ile POI (turistik yerler) verilerini getir
class GeoapifyService {
  // API Key - Kullanıcı kendi API key'ini buraya ekleyebilir
  // https://www.geoapify.com/ adresinden ücretsiz key alınabilir
  static const String apiKey = 'YOUR_GEOAPIFY_API_KEY';
  static const String baseUrl = 'https://api.geoapify.com/v2';

  /// Belirli bir konum çevresindeki turistik yerleri getir
  Future<List<Map<String, dynamic>>> getPlacesNearby({
    required double latitude,
    required double longitude,
    int radiusMeters = 10000,
    List<String> categories = const [
      'tourism.attraction',
      'tourism.sights',
      'heritage',
      'building.historic',
      'natural',
      'entertainment.museum',
      'entertainment.culture',
    ],
  }) async {
    try {
      // Kategorileri birleştir
      final categoriesParam = categories.join(',');

      final url = Uri.parse(
        '$baseUrl/places?'
        'categories=$categoriesParam'
        '&filter=circle:$longitude,$latitude,$radiusMeters'
        '&limit=50'
        '&apiKey=$apiKey',
      );

      final response = await http.get(url);

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        final features = data['features'] as List? ?? [];

        return features.map<Map<String, dynamic>>((feature) {
          final properties = feature['properties'] as Map<String, dynamic>;
          final geometry = feature['geometry'];
          final coordinates = geometry['coordinates'] as List;

          return {
            'name': properties['name'] ?? 'İsimsiz Yer',
            'category': _getCategoryName(properties['categories']),
            'description': properties['formatted'] ?? '',
            'latitude': coordinates[1],
            'longitude': coordinates[0],
            'address': properties['address_line2'] ?? '',
            'place_id': properties['place_id'] ?? '',
          };
        }).toList();
      } else {
        debugPrint('Geoapify API hatası: ${response.statusCode}');
        return [];
      }
    } catch (e) {
      debugPrint('POI verileri yüklenirken hata: $e');
      return [];
    }
  }

  /// Şehir bazlı turistik yerleri getir
  Future<List<Map<String, dynamic>>> getTouristAttractionsByCity({
    required String cityName,
    required double latitude,
    required double longitude,
  }) async {
    return await getPlacesNearby(
      latitude: latitude,
      longitude: longitude,
      radiusMeters: 30000, // 30km yarıçap
      categories: [
        'tourism.attraction',
        'tourism.sights',
        'heritage.unesco',
        'building.historic',
        'natural.beach',
        'natural.mountain',
        'natural.waterfall',
        'entertainment.museum',
        'entertainment.culture',
        'entertainment.theme_park',
      ],
    );
  }

  /// Kategori ismini Türkçeleştir
  String _getCategoryName(dynamic categories) {
    if (categories == null) return 'Diğer';

    final List<String> cats = categories is List
        ? List<String>.from(categories)
        : [];

    if (cats.any((c) => c.contains('tourism'))) return 'Turistik Yer';
    if (cats.any((c) => c.contains('heritage'))) return 'Tarihi Yerler';
    if (cats.any((c) => c.contains('museum'))) return 'Müze';
    if (cats.any((c) => c.contains('natural'))) return 'Doğal Güzellikler';
    if (cats.any((c) => c.contains('beach'))) return 'Plaj';
    if (cats.any((c) => c.contains('entertainment'))) return 'Eğlence';

    return 'Diğer';
  }

  /// API key kontrolü
  bool hasValidApiKey() {
    return apiKey.isNotEmpty && apiKey != 'YOUR_GEOAPIFY_API_KEY';
  }

  /// Sample/demo POI verisi (API key yoksa veya hata varsa)
  List<Map<String, dynamic>> getDemoPlaces(double lat, double lng) {
    return [
      {
        'name': 'Tarihi Merkez',
        'category': 'Tarihi Yerler',
        'description': 'Şehir merkezi tarihi bölge',
        'latitude': lat + 0.01,
        'longitude': lng + 0.01,
        'address': '',
        'place_id': 'demo_1',
      },
      {
        'name': 'Yerel Müze',
        'category': 'Müze',
        'description': 'Bölgesel tarih müzesi',
        'latitude': lat - 0.01,
        'longitude': lng + 0.01,
        'address': '',
        'place_id': 'demo_2',
      },
      {
        'name': 'Doğa Parkı',
        'category': 'Doğal Güzellikler',
        'description': 'Şehiriçi milli park',
        'latitude': lat + 0.01,
        'longitude': lng - 0.01,
        'address': '',
        'place_id': 'demo_3',
      },
    ];
  }
}
