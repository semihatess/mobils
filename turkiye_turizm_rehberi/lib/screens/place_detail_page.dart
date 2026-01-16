import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:geolocator/geolocator.dart';
import 'dart:ui'; // ImageFilter için
import '../models/place.dart';
import '../services/weather_service.dart';
import '../services/favorite_service.dart';
import '../services/database_helper.dart';

// ... (existing imports)

import '../services/istanbul_data_service.dart';
import '../main.dart'; // localeNotifier

class PlaceDetailPage extends StatefulWidget {
  final Place place;

  const PlaceDetailPage({super.key, required this.place});

  @override
  State<PlaceDetailPage> createState() => _PlaceDetailPageState();
}

class _PlaceDetailPageState extends State<PlaceDetailPage> {
  int _currentImageIndex = 0;

  // Servisler
  final WeatherService _weatherService = WeatherService();
  final FavoriteService _favoriteService = FavoriteService();
  final IstanbulDataService _dataService = IstanbulDataService();
  final DatabaseHelper _databaseHelper = DatabaseHelper();

  // State
  Map<String, dynamic>? _weatherData;
  bool _isFavorite = false;
  bool _isVisited = false;
  List<Place> _nearbyPlaces = [];
  bool _isLoadingNearby = true;
  // ... (existing code)

  Future<void> _loadData() async {
    // 1. Favori durumu
    final isFav = await _favoriteService.isFavorite(widget.place.id);

    // 2. Ziyaret durumu
    bool isVisitedVal = false;
    try {
      isVisitedVal = await _databaseHelper.isVisited(widget.place.id);
    } catch (e) {
      debugPrint('Database error: $e');
    }

    // 3. Hava durumu
    final weather = await _weatherService.getCurrentWeather(
      widget.place.latitude,
      widget.place.longitude,
    );

    // 4. Yakındaki yerler
    final allPlaces = await _dataService.loadPlaces();
    final nearby = _calculateNearbyPlaces(allPlaces);

    if (mounted) {
      setState(() {
        _isFavorite = isFav;
        _isVisited = isVisitedVal;
        _weatherData = weather;
        _nearbyPlaces = nearby;
        _isLoadingNearby = false;
      });
    }
  }

  // ... (existing helper methods)

  Future<void> _toggleFavorite() async {
    await _favoriteService.toggleFavorite(widget.place.id);
    setState(() {
      _isFavorite = !_isFavorite;
    });
    // ... (existing snackbar code)
  }

  Future<void> _toggleVisited() async {
    if (_isVisited) {
      await _databaseHelper.deleteVisit(widget.place.id);
    } else {
      await _databaseHelper.insertVisit(widget.place.id);
    }

    setState(() {
      _isVisited = !_isVisited;
    });

    if (!mounted) return;

    final msg = _isVisited
        ? (_currentLang == 'en'
              ? 'Marked as visited'
              : 'Gidildi olarak işaretlendi')
        : (_currentLang == 'en'
              ? 'Removed from visited'
              : 'Gidilenlerden kaldırıldı');

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(msg),
        backgroundColor: _isVisited ? Colors.green : Colors.grey,
        duration: const Duration(seconds: 1),
      ),
    );
  }

  String get _currentLang => localeNotifier.value.languageCode;

  final Map<String, Map<String, String>> _localizedStrings = {
    'tr': {
      'about': 'Hakkında',
      'activities': 'Yapılabilecek Aktiviteler',
      'location': 'Konum',
      'how_to_go': 'Nasıl Gidilir?',
      'get_directions': 'Yol Tarifi Al',
      'loc_closed': 'Konum servisleri kapalı. Lütfen açın.',
      'loc_denied': 'Konum izni reddedildi.',
      'loc_permanent_denied': 'Konum izni kalıcı olarak reddedildi.',
      'map_error': 'Harita uygulaması açılamadı.',
      'error': 'Bir hata oluştu. Lütfen tekrar deneyin.',
      'nearby_places': 'Yakındaki Yerler',
      'current_weather': 'Anlık Hava Durumu',
      'km_away': 'km uzakta',
    },
    'en': {
      'about': 'About',
      'activities': 'Activities',
      'location': 'Location',
      'how_to_go': 'How to Go?',
      'get_directions': 'Get Directions',
      'loc_closed': 'Location services are disabled. Please enable them.',
      'loc_denied': 'Location permission denied.',
      'loc_permanent_denied': 'Location permission permanently denied.',
      'map_error': 'Could not open map application.',
      'error': 'An error occurred. Please try again.',
      'nearby_places': 'Nearby Places',
      'current_weather': 'Current Weather',
      'km_away': 'km away',
    },
  };

  String _t(String key) => _localizedStrings[_currentLang]?[key] ?? key;

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  List<Place> _calculateNearbyPlaces(List<Place> allPlaces) {
    // Kendisi hariç yerleri al
    final otherPlaces = allPlaces
        .where((p) => p.id != widget.place.id)
        .toList();

    // Mesafeye göre sırala
    otherPlaces.sort((a, b) {
      final distA = Geolocator.distanceBetween(
        widget.place.latitude,
        widget.place.longitude,
        a.latitude,
        a.longitude,
      );
      final distB = Geolocator.distanceBetween(
        widget.place.latitude,
        widget.place.longitude,
        b.latitude,
        b.longitude,
      );
      return distA.compareTo(distB);
    });

    // İlk 5 yeri döndür
    return otherPlaces.take(5).toList();
  }

  double _getDistance(Place other) {
    final distMeters = Geolocator.distanceBetween(
      widget.place.latitude,
      widget.place.longitude,
      other.latitude,
      other.longitude,
    );
    return distMeters / 1000; // km cinsinden
  }

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<Locale>(
      valueListenable: localeNotifier,
      builder: (context, locale, child) {
        return Scaffold(
          extendBodyBehindAppBar: true, // Resim status bar altına girsin
          appBar: AppBar(
            backgroundColor: Colors.transparent,
            elevation: 0,
            leading: Container(
              margin: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: Colors.black26,
                shape: BoxShape.circle,
              ),
              child: IconButton(
                icon: const Icon(Icons.arrow_back, color: Colors.white),
                onPressed: () => Navigator.pop(context),
              ),
            ),
            actions: [
              Container(
                margin: const EdgeInsets.only(right: 16, top: 8, bottom: 8),
                decoration: BoxDecoration(
                  color: Colors.black26,
                  shape: BoxShape.circle,
                ),
                child: IconButton(
                  icon: Icon(
                    _isFavorite ? Icons.favorite : Icons.favorite_border,
                    color: _isFavorite ? Colors.red : Colors.white,
                    size: 28,
                  ),
                  onPressed: _toggleFavorite,
                ),
              ),
            ],
          ),
          body: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Resim ve Hava Durumu Alanı
                Stack(
                  children: [
                    // Resim Slider
                    SizedBox(
                      height: 350,
                      width: double.infinity,
                      child: _buildImageSlider(),
                    ),

                    // Alt Gradient (Yazı okunabilirliği için)
                    Positioned(
                      bottom: 0,
                      left: 0,
                      right: 0,
                      height: 100,
                      child: Container(
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.bottomCenter,
                            end: Alignment.topCenter,
                            colors: [
                              Colors.black.withValues(alpha: 0.8),
                              Colors.transparent,
                            ],
                          ),
                        ),
                      ),
                    ),

                    // İsim ve Kategori (Resmin üzerinde)
                    Positioned(
                      bottom: 20,
                      left: 20,
                      right: 20,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 10,
                              vertical: 4,
                            ),
                            decoration: BoxDecoration(
                              color: Colors.red.shade700,
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Text(
                              widget.place.getCategory(_currentLang),
                              style: const TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                                fontSize: 12,
                              ),
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            widget.place.getName(_currentLang),
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 28,
                              fontWeight: FontWeight.bold,
                              shadows: [
                                Shadow(blurRadius: 10, color: Colors.black),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),

                    // Hava Durumu Overlay (Sağ Üst)
                    if (_weatherData != null)
                      Positioned(
                        top: 100, // AppBar'ın altında
                        right: 20,
                        child: _buildWeatherOverlay(),
                      ),
                  ],
                ),

                // İçerik
                Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Açıklama
                      _buildSectionTitle(_t('about')),
                      const SizedBox(height: 10),
                      Text(
                        widget.place.getDescription(_currentLang),
                        style: TextStyle(
                          fontSize: 16,
                          color: Colors.grey.shade800,
                          height: 1.6,
                        ),
                      ),
                      const SizedBox(height: 30),

                      // Aktiviteler
                      _buildSectionTitle(_t('activities')),
                      const SizedBox(height: 12),
                      ...widget.place
                          .getActivities(_currentLang)
                          .map(
                            (activity) => Padding(
                              padding: const EdgeInsets.only(bottom: 8),
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Icon(
                                    Icons.check_circle,
                                    color: Colors.green.shade600,
                                    size: 20,
                                  ),
                                  const SizedBox(width: 10),
                                  Expanded(
                                    child: Text(
                                      activity,
                                      style: const TextStyle(fontSize: 16),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                      const SizedBox(height: 30),

                      // Ulaşım ve Yol Tarifi
                      _buildSectionTitle(_t('how_to_go')),
                      const SizedBox(height: 12),
                      if (widget.place.getTransportation(_currentLang) != null)
                        Container(
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            color: Colors.blue.shade50,
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(color: Colors.blue.shade100),
                          ),
                          child: Row(
                            children: [
                              Icon(
                                Icons.directions_bus,
                                color: Colors.blue.shade800,
                                size: 28,
                              ),
                              const SizedBox(width: 16),
                              Expanded(
                                child: Text(
                                  widget.place.getTransportation(_currentLang)!,
                                  style: TextStyle(
                                    color: Colors.blue.shade900,
                                    fontSize: 15,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      const SizedBox(height: 16),
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton.icon(
                          onPressed: _openMapsForDirections,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFF1E3A8A),
                            foregroundColor: Colors.white,
                            padding: const EdgeInsets.symmetric(vertical: 16),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                            elevation: 4,
                          ),
                          icon: const Icon(Icons.navigation),
                          label: Text(
                            _t('get_directions'),
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 12),
                      SizedBox(
                        width: double.infinity,
                        child: OutlinedButton.icon(
                          onPressed: _toggleVisited,
                          style: OutlinedButton.styleFrom(
                            foregroundColor: _isVisited
                                ? Colors.green.shade700
                                : Colors.grey.shade700,
                            side: BorderSide(
                              color: _isVisited
                                  ? Colors.green.shade700
                                  : Colors.grey.shade400,
                              width: 2,
                            ),
                            padding: const EdgeInsets.symmetric(vertical: 16),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          icon: Icon(
                            _isVisited
                                ? Icons.check_circle
                                : Icons.check_circle_outline,
                          ),
                          label: Text(
                            _isVisited
                                ? (_currentLang == 'en'
                                      ? 'Visited'
                                      : 'Ziyaret Edildi')
                                : (_currentLang == 'en'
                                      ? 'Mark as Visited'
                                      : 'Gittim Olarak İşaretle'),
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 30),

                      // Harita
                      _buildSectionTitle(_t('location')),
                      const SizedBox(height: 12),
                      Container(
                        height: 200,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(15),
                          border: Border.all(color: Colors.grey.shade300),
                        ),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(15),
                          child: FlutterMap(
                            options: MapOptions(
                              initialCenter: LatLng(
                                widget.place.latitude,
                                widget.place.longitude,
                              ),
                              initialZoom: 15.0,
                            ),
                            children: [
                              TileLayer(
                                urlTemplate:
                                    'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                                userAgentPackageName:
                                    'com.example.istanbul_rehberi',
                              ),
                              MarkerLayer(
                                markers: [
                                  Marker(
                                    width: 50,
                                    height: 50,
                                    point: LatLng(
                                      widget.place.latitude,
                                      widget.place.longitude,
                                    ),
                                    child: Icon(
                                      Icons.location_on,
                                      color: Colors.red.shade700,
                                      size: 45,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(height: 30),

                      // Yakındaki Yerler
                      if (!_isLoadingNearby && _nearbyPlaces.isNotEmpty)
                        _buildSectionTitle(_t('nearby_places')),
                      if (!_isLoadingNearby && _nearbyPlaces.isNotEmpty)
                        const SizedBox(height: 16),
                      if (!_isLoadingNearby && _nearbyPlaces.isNotEmpty)
                        _buildNearbyPlacesList(),

                      const SizedBox(height: 40),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildSectionTitle(String title) {
    return Text(
      title,
      style: const TextStyle(
        fontSize: 22,
        fontWeight: FontWeight.bold,
        color: Colors.black87,
      ),
    );
  }

  Widget _buildWeatherOverlay() {
    final weatherCode = _weatherData!['weathercode'] as int;
    final temp = _weatherData!['temperature'] as double;
    final weatherInfo = WeatherService.getWeatherIconAndText(
      weatherCode,
      _currentLang,
    );

    return ClipRRect(
      borderRadius: BorderRadius.circular(20),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 5, sigmaY: 5),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          decoration: BoxDecoration(
            color: Colors.black.withValues(alpha: 0.4),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: Colors.white24),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(weatherInfo['icon'], color: Colors.white, size: 20),
              const SizedBox(width: 8),
              Text(
                '$temp°C',
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 18,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildNearbyPlacesList() {
    return SizedBox(
      height: 180,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: _nearbyPlaces.length,
        itemBuilder: (context, index) {
          final nearbyPlace = _nearbyPlaces[index];
          final distance = _getDistance(nearbyPlace);
          return GestureDetector(
            onTap: () {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(
                  builder: (context) => PlaceDetailPage(place: nearbyPlace),
                ),
              );
            },
            child: Container(
              width: 140,
              margin: const EdgeInsets.only(right: 12),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.withValues(alpha: 0.2),
                    blurRadius: 5,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: ClipRRect(
                      borderRadius: const BorderRadius.vertical(
                        top: Radius.circular(12),
                      ),
                      child: Image.asset(
                        nearbyPlace.images.isNotEmpty
                            ? 'assets/images/${nearbyPlace.images.first}'
                            : 'assets/images/placeholder.jpg',
                        fit: BoxFit.cover,
                        width: double.infinity,
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          nearbyPlace.getName(_currentLang),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 13,
                          ),
                        ),
                        Text(
                          '${distance.toStringAsFixed(1)} ${_t('km_away')}',
                          style: TextStyle(
                            color: Colors.grey.shade600,
                            fontSize: 11,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildImageSlider() {
    return Stack(
      children: [
        PageView.builder(
          itemCount: widget.place.images.length,
          onPageChanged: (index) {
            setState(() {
              _currentImageIndex = index;
            });
          },
          itemBuilder: (context, index) {
            return Image.asset(
              'assets/images/${widget.place.images[index]}',
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) {
                return Container(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [Colors.grey.shade300, Colors.grey.shade400],
                    ),
                  ),
                  child: Center(
                    child: Icon(
                      Icons.broken_image,
                      size: 50,
                      color: Colors.grey.shade600,
                    ),
                  ),
                );
              },
            );
          },
        ),

        // Dot indicators
        if (widget.place.images.length > 1)
          Positioned(
            bottom: 20,
            left: 0,
            right: 0,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(
                widget.place.images.length,
                (index) => Container(
                  margin: const EdgeInsets.symmetric(horizontal: 4),
                  width: 8,
                  height: 8,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: _currentImageIndex == index
                        ? Colors.white
                        : Colors.white.withValues(alpha: 0.4),
                  ),
                ),
              ),
            ),
          ),
      ],
    );
  }

  Future<void> _openMapsForDirections() async {
    try {
      // Kullanıcının konumunu al
      bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!mounted) return;
      if (!serviceEnabled) {
        _showSnackBar('Konum servisleri kapalı. Lütfen açın.');
        return;
      }

      LocationPermission permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
        if (!mounted) return;
        if (permission == LocationPermission.denied) {
          _showSnackBar('Konum izni reddedildi.');
          return;
        }
      }

      if (permission == LocationPermission.deniedForever) {
        if (!mounted) return;
        _showSnackBar('Konum izni kalıcı olarak reddedildi.');
        return;
      }

      // Mevcut konumu al
      Position position = await Geolocator.getCurrentPosition(
        locationSettings: const LocationSettings(
          accuracy: LocationAccuracy.high,
        ),
      );
      if (!mounted) return;

      // Google Maps URL'i oluştur
      final destLat = widget.place.latitude;
      final destLng = widget.place.longitude;
      final userLat = position.latitude;
      final userLng = position.longitude;

      // Google Maps veya Apple Maps URL'i
      final googleMapsUrl = Uri.parse(
        'https://www.google.com/maps/dir/?api=1&origin=$userLat,$userLng&destination=$destLat,$destLng&travelmode=transit',
      );

      // URL'i aç
      if (await canLaunchUrl(googleMapsUrl)) {
        await launchUrl(googleMapsUrl, mode: LaunchMode.externalApplication);
      } else {
        if (!mounted) return;
        _showSnackBar('Harita uygulaması açılamadı.');
      }
    } catch (e) {
      debugPrint('Yol tarifi hatası: $e');
      if (!mounted) return;
      _showSnackBar('Bir hata oluştu. Lütfen tekrar deneyin.');
    }
  }

  void _showSnackBar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: Colors.red.shade700,
        duration: const Duration(seconds: 3),
      ),
    );
  }
}
