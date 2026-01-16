import 'package:flutter/material.dart';
import '../models/place.dart';
import '../services/istanbul_data_service.dart';
import '../services/database_helper.dart';
import 'place_detail_page.dart';
import '../main.dart'; // localeNotifier

class VisitedPlacesPage extends StatefulWidget {
  const VisitedPlacesPage({super.key});

  @override
  State<VisitedPlacesPage> createState() => _VisitedPlacesPageState();
}

class _VisitedPlacesPageState extends State<VisitedPlacesPage> {
  final IstanbulDataService _dataService = IstanbulDataService();
  final DatabaseHelper _databaseHelper = DatabaseHelper();
  List<Place> _visitedPlaces = [];
  bool _isLoading = true;

  String get _currentLang => localeNotifier.value.languageCode;

  final Map<String, Map<String, String>> _localizedStrings = {
    'tr': {
      'visited_places': 'Gittiğim Yerler',
      'empty_title': 'Henüz gittiğiniz yer yok',
      'empty_desc': 'Ziyaret ettiğiniz yerleri işaretleyin',
      'removed': 'Listeden çıkarıldı',
      'visited': 'ZİYARET EDİLDİ',
    },
    'en': {
      'visited_places': 'Visited Places',
      'empty_title': 'No visited places yet',
      'empty_desc': 'Mark places you have visited',
      'removed': 'Removed from list',
      'visited': 'VISITED',
    },
  };

  String _t(String key) => _localizedStrings[_currentLang]?[key] ?? key;

  @override
  void initState() {
    super.initState();
    _loadVisitedPlaces();
  }

  Future<void> _loadVisitedPlaces() async {
    setState(() => _isLoading = true);
    // Use try-catch to handle DB init issues gracefully if any
    try {
      final visitedIds = await _databaseHelper.getVisitedPlaceIds();
      final allPlaces = await _dataService.loadPlaces();

      final places = allPlaces.where((p) => visitedIds.contains(p.id)).toList();

      if (mounted) {
        setState(() {
          _visitedPlaces = places;
        });
      }
    } catch (e) {
      debugPrint("Error loading visited places: $e");
    } finally {
      if (mounted) {
        setState(() => _isLoading = false);
      }
    }
  }

  Future<void> _removeVisit(String placeId) async {
    await _databaseHelper.deleteVisit(placeId);
    await _loadVisitedPlaces();

    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(_t('removed')),
          duration: const Duration(seconds: 1),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<Locale>(
      valueListenable: localeNotifier,
      builder: (context, locale, child) {
        return Scaffold(
          appBar: AppBar(
            title: Text(
              _t('visited_places'),
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            backgroundColor: const Color(0xFF1E3A8A),
            foregroundColor: Colors.white,
          ),
          body: _isLoading
              ? const Center(child: CircularProgressIndicator())
              : _visitedPlaces.isEmpty
              ? _buildEmptyState()
              : RefreshIndicator(
                  onRefresh: _loadVisitedPlaces,
                  child: ListView.builder(
                    padding: const EdgeInsets.all(16),
                    itemCount: _visitedPlaces.length,
                    itemBuilder: (context, index) {
                      final place = _visitedPlaces[index];
                      return _buildVisitedCard(place);
                    },
                  ),
                ),
        );
      },
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.check_circle_outline,
            size: 100,
            color: Colors.grey.shade400,
          ),
          const SizedBox(height: 20),
          Text(
            _t('empty_title'),
            style: TextStyle(
              fontSize: 20,
              color: Colors.grey.shade600,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 10),
          Text(
            _t('empty_desc'),
            style: TextStyle(fontSize: 14, color: Colors.grey.shade500),
          ),
        ],
      ),
    );
  }

  Widget _buildVisitedCard(Place place) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      child: InkWell(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => PlaceDetailPage(place: place),
            ),
          ).then((_) => _loadVisitedPlaces());
        },
        borderRadius: BorderRadius.circular(15),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              children: [
                Container(
                  height: 180,
                  decoration: BoxDecoration(
                    borderRadius: const BorderRadius.only(
                      topLeft: Radius.circular(15),
                      topRight: Radius.circular(15),
                    ),
                    image: DecorationImage(
                      image: AssetImage(
                        place.images.isNotEmpty
                            ? 'assets/images/${place.images.first}'
                            : 'assets/images/placeholder.jpg',
                      ),
                      fit: BoxFit.cover,
                    ),
                    color: Colors.grey.shade300,
                  ),
                ),

                // Remove button
                Positioned(
                  top: 10,
                  right: 10,
                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.2),
                          blurRadius: 8,
                        ),
                      ],
                    ),
                    child: IconButton(
                      icon: Icon(Icons.delete, color: Colors.red.shade700),
                      onPressed: () => _removeVisit(place.id),
                    ),
                  ),
                ),

                // Visited Badge
                Positioned(
                  bottom: 10,
                  left: 10,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 5,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.green,
                      borderRadius: BorderRadius.circular(20),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.2),
                          blurRadius: 8,
                        ),
                      ],
                    ),
                    child: Row(
                      children: [
                        const Icon(Icons.check, color: Colors.white, size: 16),
                        const SizedBox(width: 4),
                        Text(
                          _t('visited'),
                          style: const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),

            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    place.getName(_currentLang),
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: const Color(0xFF1E3A8A).withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      place.getCategory(_currentLang),
                      style: const TextStyle(
                        fontSize: 12,
                        color: Color(0xFF1E3A8A),
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
