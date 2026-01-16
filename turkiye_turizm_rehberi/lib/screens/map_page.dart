import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import '../models/place.dart';
import '../services/istanbul_data_service.dart';
import 'place_detail_page.dart';
import '../main.dart'; // localeNotifier erişimi için

class MapPage extends StatefulWidget {
  const MapPage({super.key});

  @override
  State<MapPage> createState() => _MapPageState();
}

class _MapPageState extends State<MapPage> {
  final IstanbulDataService _dataService = IstanbulDataService();
  final MapController _mapController = MapController();

  List<Place> _allPlaces = [];
  List<Marker> _markers = [];
  bool _isLoading = true;
  String? _selectedCategory;

  static const LatLng _istanbulCenter = LatLng(41.0082, 28.9784);
  static const double _initialZoom = 11.0;

  String get _currentLang => localeNotifier.value.languageCode;

  final Map<String, Map<String, String>> _localizedStrings = {
    'tr': {
      'map_title': 'İstanbul Haritası',
      'all': 'Tümü',
      'historical_places': 'Tarihi Yerler',
      'natural_beauties': 'Doğal Güzellikler',
      'activities': 'Aktiviteler',
      'shopping': 'Alışveriş',
      'local_tastes': 'Yöresel Lezzetler',
      'historical_restaurants': 'Tarihi Restoranlar',
      'click_for_details': 'Marker\'lara tıklayarak detayları görün',
      'tourist_place': 'Turistik Yer',
      'place': 'Yer',
    },
    'en': {
      'map_title': 'Istanbul Map',
      'all': 'All',
      'historical_places': 'Historical Places',
      'natural_beauties': 'Natural Beauties',
      'activities': 'Activities',
      'shopping': 'Shopping',
      'local_tastes': 'Local Tastes',
      'historical_restaurants': 'Historical Restaurants',
      'click_for_details': 'Click markers to see details',
      'tourist_place': 'Tourist Place',
      'place': 'Place',
    },
  };

  String _t(String key) => _localizedStrings[_currentLang]?[key] ?? key;

  @override
  void initState() {
    super.initState();
    _loadPlaces();
  }

  Future<void> _loadPlaces() async {
    setState(() => _isLoading = true);
    try {
      final places = await _dataService.loadPlaces();
      setState(() {
        _allPlaces = places;
        _createMarkers();
        _isLoading = false;
      });
    } catch (e) {
      debugPrint('Yerler yüklenirken hata: $e');
      setState(() => _isLoading = false);
    }
  }

  Widget _buildMarkerIcon(Place place) {
    IconData iconData;
    Color color;
    Color iconColor = Colors.white;

    final String nameCheck = place.name.toLowerCase();
    final String categoryCheck = place.category.toLowerCase();

    // Detaylı İkon Mantığı (Hem İsim hem Kategori Kontrolü)
    if (nameCheck.contains('cami') ||
        nameCheck.contains('mosque') ||
        categoryCheck.contains('cami')) {
      iconData = Icons.mosque;
      color = Colors.teal.shade700;
    } else if (nameCheck.contains('kilise') || nameCheck.contains('church')) {
      iconData = Icons.church;
      color = Colors.indigo.shade700;
    } else if (nameCheck.contains('müze') ||
        nameCheck.contains('museum') ||
        categoryCheck.contains('müze')) {
      iconData = Icons.museum;
      color = Colors.brown.shade700;
    } else if (nameCheck.contains('saray') ||
        nameCheck.contains('palace') ||
        nameCheck.contains('kasır')) {
      iconData = Icons.account_balance; // Saray için
      color = Colors.brown.shade800;
    } else if (nameCheck.contains('kule') ||
        nameCheck.contains('tower') ||
        nameCheck.contains('dikilitaş')) {
      iconData = Icons.location_city;
      color = Colors.purple.shade700;
    } else if (nameCheck.contains('park') ||
        nameCheck.contains('koru') ||
        nameCheck.contains('bahçe') ||
        categoryCheck.contains('park') ||
        categoryCheck.contains('doğal')) {
      iconData = Icons.park;
      color = Colors.green.shade700;
    } else if (nameCheck.contains('ada') || nameCheck.contains('island')) {
      iconData = Icons.landscape;
      color = Colors.blue.shade600;
    } else if (categoryCheck.contains('restoran') ||
        categoryCheck.contains('yemek') ||
        nameCheck.contains('restoran') ||
        nameCheck.contains('lokanta') ||
        nameCheck.contains('köfte')) {
      iconData = Icons.restaurant;
      color = Colors.orange.shade800;
    } else if (nameCheck.contains('çarşı') ||
        nameCheck.contains('bazaar') ||
        nameCheck.contains('pasaj') ||
        categoryCheck.contains('alışveriş')) {
      iconData = Icons.shopping_basket;
      color = Colors.deepOrange.shade700;
    } else if (nameCheck.contains('sarnıç') || nameCheck.contains('cistern')) {
      iconData = Icons.water_drop;
      color = Colors.blue.shade900;
    } else {
      iconData = Icons.location_on;
      color = Colors.red.shade700;
    }

    return Container(
      width: 50,
      height: 50,
      decoration: BoxDecoration(
        color: color,
        shape: BoxShape.circle,
        border: Border.all(color: Colors.white, width: 2),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.35),
            blurRadius: 6,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Icon(iconData, color: iconColor, size: 28),
    );
  }

  void _createMarkers() {
    final placesToShow = _selectedCategory == null
        ? _allPlaces
        : _allPlaces
              .where((place) => place.category == _selectedCategory)
              .toList();

    _markers = placesToShow.map((place) {
      return Marker(
        width: 50, // Container boyutu
        height: 50,
        point: LatLng(place.latitude, place.longitude),
        child: GestureDetector(
          onTap: () {
            _onPlaceSelected(place);
            _mapController.move(LatLng(place.latitude, place.longitude), 14.0);
          },
          child: _buildMarkerIcon(place),
        ),
      );
    }).toList();
  }

  void _onPlaceSelected(Place place) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => PlaceDetailPage(place: place)),
    );
  }

  void _filterByCategory(String? category) {
    setState(() {
      _selectedCategory = category;
      _createMarkers();
    });
  }

  @override
  Widget build(BuildContext context) {
    // Dil değiştiğinde UI güncellensin diye ValueListenableBuilder ile sarabiliriz
    // veya HomePage'deki değişiklik burayı da tetikler.
    return ValueListenableBuilder<Locale>(
      valueListenable: localeNotifier,
      builder: (context, locale, child) {
        return Scaffold(
          appBar: AppBar(
            title: Text(
              _t('map_title'),
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            backgroundColor: const Color(0xFF1E3A8A),
            foregroundColor: Colors.white,
            actions: [
              PopupMenuButton<String>(
                icon: const Icon(Icons.filter_list),
                onSelected: _filterByCategory,
                itemBuilder: (context) => [
                  PopupMenuItem(value: null, child: Text(_t('all'))),
                  PopupMenuItem(
                    value: 'Tarihi Yerler',
                    child: Text(_t('historical_places')),
                  ),
                  PopupMenuItem(
                    value: 'Tarihi Restoranlar', // Yeni kategori
                    child: Text(_t('historical_restaurants')),
                  ),
                  PopupMenuItem(
                    value: 'Doğal Güzellikler',
                    child: Text(_t('natural_beauties')),
                  ),
                  PopupMenuItem(
                    value: 'Aktiviteler',
                    child: Text(_t('activities')),
                  ),
                  PopupMenuItem(
                    value: 'Alışveriş',
                    child: Text(_t('shopping')),
                  ),
                  PopupMenuItem(
                    value: 'Yöresel Lezzetler',
                    child: Text(_t('local_tastes')),
                  ),
                ],
              ),
            ],
          ),
          body: Stack(
            children: [
              FlutterMap(
                mapController: _mapController,
                options: MapOptions(
                  initialCenter: _istanbulCenter,
                  initialZoom: _initialZoom,
                  minZoom: 10.0,
                  maxZoom: 18.0,
                ),
                children: [
                  TileLayer(
                    urlTemplate:
                        'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                    userAgentPackageName: 'com.example.istanbul_rehberi',
                    maxZoom: 19,
                  ),
                  MarkerLayer(markers: _markers),
                ],
              ),

              if (_isLoading)
                Container(
                  color: Colors.black45,
                  child: const Center(
                    child: CircularProgressIndicator(color: Colors.white),
                  ),
                ),

              Positioned(
                top: 10,
                left: 10,
                right: 10,
                child: _buildInfoPanel(),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildInfoPanel() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.1),
            blurRadius: 8,
            spreadRadius: 2,
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            children: [
              const Icon(
                Icons.location_city,
                color: Color(0xFF1E3A8A),
                size: 20,
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  _selectedCategory == null
                      ? '${_allPlaces.length} ${_t('tourist_place')}'
                      : '$_selectedCategory - ${_markers.length} ${_t('place')}',
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 4),
          Text(
            _t('click_for_details'),
            style: const TextStyle(fontSize: 12, color: Colors.grey),
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    _mapController.dispose();
    super.dispose();
  }
}
