import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import '../models/place.dart';

class IstanbulDataService {
  static List<Place>? _places;

  // İstanbul yerlerini JSON'dan yükle
  Future<List<Place>> loadPlaces() async {
    if (_places != null) {
      return _places!;
    }

    try {
      final String jsonString = await rootBundle.loadString(
        'assets/data/istanbul_data.json',
      );
      final Map<String, dynamic> jsonData = json.decode(jsonString);

      _places = (jsonData['places'] as List)
          .map((placeJson) => Place.fromJson(placeJson))
          .toList();

      return _places!;
    } catch (e) {
      debugPrint('Veri yükleme hatası: $e');
      return [];
    }
  }

  // ID'ye göre yer bul
  Future<Place?> getPlaceById(String placeId) async {
    final places = await loadPlaces();
    try {
      return places.firstWhere((place) => place.id == placeId);
    } catch (e) {
      return null;
    }
  }

  // Yer ara
  Future<List<Place>> searchPlaces(String query) async {
    final places = await loadPlaces();

    if (query.isEmpty) {
      return places;
    }

    return places.where((place) {
      return place.name.toLowerCase().contains(query.toLowerCase()) ||
          place.description.toLowerCase().contains(query.toLowerCase()) ||
          place.category.toLowerCase().contains(query.toLowerCase());
    }).toList();
  }

  // Kategoriye göre filtrele
  Future<List<Place>> getPlacesByCategory(String category) async {
    final places = await loadPlaces();
    return places.where((place) => place.category == category).toList();
  }

  // Tüm kategorileri getir
  Future<List<String>> getAllCategories() async {
    final places = await loadPlaces();
    final categories = places.map((place) => place.category).toSet().toList();
    return categories;
  }
}
