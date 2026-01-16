class Place {
  final String id;
  final String name;
  final String nameEn; // English Name
  final String category;
  final String categoryEn; // English Category
  final String description;
  final String descriptionEn; // English Description
  final double latitude;
  final double longitude;
  final List<String> images;
  final List<String> activities;
  final List<String> activitiesEn; // English Activities
  final String? transportation;
  final String? transportationEn; // English Transportation

  Place({
    required this.id,
    required this.name,
    this.nameEn = '',
    required this.category,
    this.categoryEn = '',
    required this.description,
    this.descriptionEn = '',
    required this.latitude,
    required this.longitude,
    required this.images,
    required this.activities,
    this.activitiesEn = const [],
    this.transportation,
    this.transportationEn,
  });

  factory Place.fromJson(Map<String, dynamic> json) {
    return Place(
      id: json['id'],
      name: json['name'],
      nameEn: json['name_en'] ?? json['name'], // Fallback to Turkish
      category: json['category'],
      categoryEn: json['category_en'] ?? json['category'],
      description: json['description'],
      descriptionEn: json['description_en'] ?? json['description'],
      latitude: json['latitude'].toDouble(),
      longitude: json['longitude'].toDouble(),
      images: List<String>.from(json['images']),
      activities: List<String>.from(json['activities']),
      activitiesEn: json['activities_en'] != null
          ? List<String>.from(json['activities_en'])
          : List<String>.from(json['activities']),
      transportation: json['transportation'],
      transportationEn: json['transportation_en'] ?? json['transportation'],
    );
  }

  // Getters for localized content based on current language code
  String getName(String langCode) => langCode == 'en' ? nameEn : name;
  String getCategory(String langCode) =>
      langCode == 'en' ? categoryEn : category;
  String getDescription(String langCode) =>
      langCode == 'en' ? descriptionEn : description;
  List<String> getActivities(String langCode) =>
      langCode == 'en' ? activitiesEn : activities;
  String? getTransportation(String langCode) =>
      langCode == 'en' ? transportationEn : transportation;

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'name_en': nameEn,
      'category': category,
      'category_en': categoryEn,
      'description': description,
      'description_en': descriptionEn,
      'latitude': latitude,
      'longitude': longitude,
      'images': images,
      'activities': activities,
      'activities_en': activitiesEn,
      'transportation': transportation,
      'transportation_en': transportationEn,
    };
  }
}
