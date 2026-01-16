import 'package:flutter/material.dart';
import '../models/place.dart';
import '../services/istanbul_data_service.dart';
import 'place_detail_page.dart';
import 'map_page.dart';
import 'favorites_page.dart';
import 'visited_places_page.dart';
import '../main.dart'; // localeNotifier erişimi için

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final IstanbulDataService _dataService = IstanbulDataService();
  List<Place> _places = [];
  List<Place> _filteredPlaces = [];
  bool _isLoading = true;
  int _currentIndex = 0;

  // Çeviri haritası
  final Map<String, Map<String, String>> _localizedStrings = {
    'tr': {
      'app_title': 'Turizm Rehberi',
      'search_hint': 'Nereye gitmek istersin?',
      'total_places': 'Turistik Yer',
      'home': 'Ana Sayfa',
      'map': 'Harita',
      'favorites': 'Favoriler',
      'detail': 'Detay',
      'istanbul': 'İstanbul',
      'visits': 'Ziyaretlerim',
    },
    'en': {
      'app_title': 'Tourism Guide',
      'search_hint': 'Where do you want to go?',
      'total_places': 'Tourist Places',
      'home': 'Home',
      'map': 'Map',
      'favorites': 'Favorites',
      'detail': 'Detail',
      'istanbul': 'Istanbul',
      'visits': 'My Visits',
    },
  };

  String get _currentLang => localeNotifier.value.languageCode;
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
        _places = places;
        _filteredPlaces = places;
        _isLoading = false;
      });
    } catch (e) {
      debugPrint('Yükleme hatası: $e');
      setState(() => _isLoading = false);
    }
  }

  void _searchPlaces(String query) {
    setState(() {
      if (query.isEmpty) {
        _filteredPlaces = _places;
      } else {
        _filteredPlaces = _places
            .where(
              (place) =>
                  place
                      .getName(_currentLang)
                      .toLowerCase()
                      .contains(query.toLowerCase()) ||
                  place
                      .getDescription(_currentLang)
                      .toLowerCase()
                      .contains(query.toLowerCase()),
            )
            .toList();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<Locale>(
      valueListenable: localeNotifier,
      builder: (context, locale, child) {
        // Dil değişince _pages listesini yeniden oluşturmak yerine
        // body'de switch case kullanmak daha reaktif olur
        return Scaffold(
          body: _buildBody(),
          bottomNavigationBar: BottomNavigationBar(
            type: BottomNavigationBarType.fixed, // Ensure items don't shift
            currentIndex: _currentIndex,
            onTap: (index) {
              setState(() {
                _currentIndex = index;
              });
            },
            selectedItemColor: const Color(0xFF1E3A8A),
            items: [
              BottomNavigationBarItem(
                icon: const Icon(Icons.home),
                label: _t('home'),
              ),
              BottomNavigationBarItem(
                icon: const Icon(Icons.map),
                label: _t('map'),
              ),
              BottomNavigationBarItem(
                icon: const Icon(Icons.favorite),
                label: _t('favorites'),
              ),
              BottomNavigationBarItem(
                backgroundColor: const Color(0xFF1E3A8A),
                icon: const Icon(Icons.beenhere),
                label: _t('visits'),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildBody() {
    switch (_currentIndex) {
      case 0:
        return _buildPlacesPage();
      case 1:
        return const MapPage();
      case 2:
        return const FavoritesPage();
      case 3:
        return const VisitedPlacesPage();
      default:
        return _buildPlacesPage();
    }
  }

  Widget _buildPlacesPage() {
    return CustomScrollView(
      slivers: [
        SliverAppBar(
          expandedHeight: 200,
          pinned: true,
          backgroundColor: const Color(0xFF1E3A8A),
          actions: [
            // Dil Değiştirme Butonu
            Padding(
              padding: const EdgeInsets.only(right: 16.0),
              child: DropdownButton<String>(
                value: _currentLang,
                icon: const Icon(Icons.language, color: Colors.white),
                dropdownColor: const Color(0xFF1E3A8A),
                underline: const SizedBox(),
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
                onChanged: (String? newValue) {
                  if (newValue != null) {
                    localeNotifier.changeLocale(Locale(newValue));
                  }
                },
                items: const [
                  DropdownMenuItem(value: 'tr', child: Text('TR')),
                  DropdownMenuItem(value: 'en', child: Text('EN')),
                ],
              ),
            ),
          ],
          flexibleSpace: FlexibleSpaceBar(
            title: Text(
              _t('app_title'),
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            background: Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [const Color(0xFF1E3A8A), Colors.blue.shade300],
                ),
              ),
              child: const Center(
                child: Icon(
                  Icons.location_city,
                  size: 80,
                  color: Colors.white54,
                ),
              ),
            ),
          ),
        ),
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Arama çubuğu
                TextField(
                  onChanged: _searchPlaces,
                  decoration: InputDecoration(
                    hintText: _t('search_hint'),
                    prefixIcon: const Icon(Icons.search),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                    filled: true,
                    fillColor: Colors.grey.shade100,
                  ),
                ),
                const SizedBox(height: 20),
                Text(
                  '${_filteredPlaces.length} ${_t('total_places')}',
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 10),
              ],
            ),
          ),
        ),
        if (_isLoading)
          const SliverFillRemaining(
            child: Center(child: CircularProgressIndicator()),
          )
        else
          SliverPadding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            sliver: SliverList(
              delegate: SliverChildBuilderDelegate((context, index) {
                final place = _filteredPlaces[index];
                return _buildPlaceCard(place);
              }, childCount: _filteredPlaces.length),
            ),
          ),
      ],
    );
  }

  Widget _buildPlaceCard(Place place) {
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
          );
        },
        borderRadius: BorderRadius.circular(15),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Görsel kaldırıldı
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
                        color: Color(0xFF1E3A8A),
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    place.getDescription(_currentLang),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(fontSize: 14, color: Colors.grey.shade700),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Icon(
                        Icons.location_on,
                        size: 16,
                        color: Colors.grey.shade600,
                      ),
                      const SizedBox(width: 4),
                      Text(
                        _t('istanbul'),
                        style: TextStyle(
                          fontSize: 12,
                          color: Colors.grey.shade600,
                        ),
                      ),
                      const Spacer(),
                      TextButton.icon(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) =>
                                  PlaceDetailPage(place: place),
                            ),
                          );
                        },
                        icon: const Icon(Icons.arrow_forward, size: 16),
                        label: Text(_t('detail')),
                      ),
                    ],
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
