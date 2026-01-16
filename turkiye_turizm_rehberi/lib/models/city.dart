import 'place.dart';

class City {
  final String id;
  final String name;
  final String description;
  final String image;
  final double latitude;
  final double longitude;
  final List<Place> places;

  City({
    required this.id,
    required this.name,
    required this.description,
    required this.image,
    required this.latitude,
    required this.longitude,
    required this.places,
  });

  factory City.fromJson(Map<String, dynamic> json) {
    return City(
      id: json['id'],
      name: json['name'],
      description: json['description'],
      image: json['image'],
      latitude: json['latitude'].toDouble(),
      longitude: json['longitude'].toDouble(),
      places: (json['places'] as List)
          .map((placeJson) => Place.fromJson(placeJson))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'description': description,
      'image': image,
      'latitude': latitude,
      'longitude': longitude,
      'places': places.map((place) => place.toJson()).toList(),
    };
  }

  // Kategoriye göre yerleri filtrele
  List<Place> getPlacesByCategory(String category) {
    return places.where((place) => place.category == category).toList();
  }

  // Tüm kategorileri getir
  List<String> getCategories() {
    return places.map((place) => place.category).toSet().toList();
  }
}
