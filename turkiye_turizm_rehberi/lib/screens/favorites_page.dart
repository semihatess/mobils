import 'package:flutter/material.dart';
import '../models/place.dart';
import '../services/istanbul_data_service.dart';
import '../services/favorite_service.dart';
import 'place_detail_page.dart';
import '../main.dart'; // localeNotifier

class FavoritesPage extends StatefulWidget {
  const FavoritesPage({super.key});

  @override
  State<FavoritesPage> createState() => _FavoritesPageState();
}

class _FavoritesPageState extends State<FavoritesPage> {
  final IstanbulDataService _dataService = IstanbulDataService();
  final FavoriteService _favoriteService = FavoriteService();
  List<Place> _favoritePlaces = [];
  bool _isLoading = true;

  String get _currentLang => localeNotifier.value.languageCode;

  final Map<String, Map<String, String>> _localizedStrings = {
    'tr': {
      'favorites': 'Favorilerim',
      'empty_title': 'Henüz favori eklemediniz',
      'empty_desc': 'Beğendiğiniz yerleri favorilere ekleyin',
      'removed': 'Favorilerden çıkarıldı',
    },
    'en': {
      'favorites': 'My Favorites',
      'empty_title': 'No favorites yet',
      'empty_desc': 'Add places you like to your favorites',
      'removed': 'Removed from favorites',
    },
  };

  String _t(String key) => _localizedStrings[_currentLang]?[key] ?? key;

  @override
  void initState() {
    super.initState();
    _loadFavorites();
  }

  Future<void> _loadFavorites() async {
    setState(() => _isLoading = true);

    final favoriteIds = await _favoriteService.getFavorites();
    final allPlaces = await _dataService.loadPlaces();

    final places = allPlaces.where((p) => favoriteIds.contains(p.id)).toList();

    if (mounted) {
      setState(() {
        _favoritePlaces = places;
        _isLoading = false;
      });
    }
  }

  Future<void> _removeFavorite(String placeId) async {
    await _favoriteService.toggleFavorite(placeId);
    await _loadFavorites();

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
              _t('favorites'),
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            backgroundColor: const Color(0xFF1E3A8A),
            foregroundColor: Colors.white,
          ),
          body: _isLoading
              ? const Center(child: CircularProgressIndicator())
              : _favoritePlaces.isEmpty
              ? _buildEmptyState()
              : RefreshIndicator(
                  onRefresh: _loadFavorites,
                  child: ListView.builder(
                    padding: const EdgeInsets.all(16),
                    itemCount: _favoritePlaces.length,
                    itemBuilder: (context, index) {
                      final place = _favoritePlaces[index];
                      return _buildFavoriteCard(place);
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
          Icon(Icons.favorite_border, size: 100, color: Colors.grey.shade400),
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

  Widget _buildFavoriteCard(Place place) {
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
          ).then((_) => _loadFavorites());
        },
        borderRadius: BorderRadius.circular(15),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Yer resmi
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

                // Favoriden çıkar butonu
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
                      onPressed: () => _removeFavorite(place.id),
                    ),
                  ),
                ),
              ],
            ),

            // Yer bilgileri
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
                  const SizedBox(height: 12),
                  Text(
                    place.getDescription(_currentLang),
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.grey.shade700,
                      height: 1.4,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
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
