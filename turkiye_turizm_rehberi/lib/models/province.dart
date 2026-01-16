/// Türkiye ili modeli
class Province {
  final int id;
  final String name;
  final double latitude;
  final double longitude;
  final String? plate;
  final String? region;
  final List<dynamic>? districts;

  Province({
    required this.id,
    required this.name,
    required this.latitude,
    required this.longitude,
    this.plate,
    this.region,
    this.districts,
  });

  factory Province.fromJson(Map<String, dynamic> json) {
    return Province(
      id: json['id'] ?? 0,
      name: json['name'] ?? '',
      latitude: _parseDouble(json['latitude']),
      longitude: _parseDouble(json['longitude']),
      plate: json['plate']?.toString(),
      region: json['region']?.toString(),
      districts: json['districts'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'latitude': latitude,
      'longitude': longitude,
      'plate': plate,
      'region': region,
      'districts': districts,
    };
  }

  static double _parseDouble(dynamic value) {
    if (value == null) return 0.0;
    if (value is double) return value;
    if (value is int) return value.toDouble();
    if (value is String) return double.tryParse(value) ?? 0.0;
    return 0.0;
  }
}
