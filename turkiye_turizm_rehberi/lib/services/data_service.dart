import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import '../models/city.dart';
import '../models/place.dart';

class DataService {
  static List<City>? _cities;

  // Şehirleri JSON'dan yükle
  Future<List<City>> loadCities() async {
    if (_cities != null) {
      return _cities!;
    }

    try {
      final String jsonString = await rootBundle.loadString(
        'assets/data/cities_data.json',
      );
      final Map<String, dynamic> jsonData = json.decode(jsonString);

      _cities = (jsonData['cities'] as List)
          .map((cityJson) => City.fromJson(cityJson))
          .toList();

      return _cities!;
    } catch (e) {
      debugPrint('Veri yükleme hatası: $e');
      return [];
    }
  }

  // ID'ye göre şehir bul
  Future<City?> getCityById(String cityId) async {
    final cities = await loadCities();
    try {
      return cities.firstWhere((city) => city.id == cityId);
    } catch (e) {
      return null;
    }
  }

  // ID'ye göre yer bul
  Future<Place?> getPlaceById(String placeId) async {
    final cities = await loadCities();

    for (var city in cities) {
      try {
        return city.places.firstWhere((place) => place.id == placeId);
      } catch (e) {
        continue;
      }
    }
    return null;
  }

  // Şehir ara
  Future<List<City>> searchCities(String query) async {
    final cities = await loadCities();

    if (query.isEmpty) {
      return cities;
    }

    return cities.where((city) {
      return city.name.toLowerCase().contains(query.toLowerCase()) ||
          city.description.toLowerCase().contains(query.toLowerCase());
    }).toList();
  }

  // Tüm turistik yerleri getir
  Future<List<Place>> getAllPlaces() async {
    final cities = await loadCities();
    List<Place> allPlaces = [];

    for (var city in cities) {
      allPlaces.addAll(city.places);
    }

    return allPlaces;
  }

  // Belirli bir şehire ait yerleri getir
  Future<List<Place>> getPlacesForCity(String cityId) async {
    final city = await getCityById(cityId);
    if (city == null) {
      return [];
    }
    return city.places;
  }
}
