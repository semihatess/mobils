import 'package:shared_preferences/shared_preferences.dart';

class FavoritesService {
  static const String _favoritesKey = 'favorites';

  // Favorilere ekle
  Future<void> addFavorite(String placeId) async {
    final prefs = await SharedPreferences.getInstance();
    List<String> favorites = prefs.getStringList(_favoritesKey) ?? [];

    if (!favorites.contains(placeId)) {
      favorites.add(placeId);
      await prefs.setStringList(_favoritesKey, favorites);
    }
  }

  // Favorilerden çıkar
  Future<void> removeFavorite(String placeId) async {
    final prefs = await SharedPreferences.getInstance();
    List<String> favorites = prefs.getStringList(_favoritesKey) ?? [];

    favorites.remove(placeId);
    await prefs.setStringList(_favoritesKey, favorites);
  }

  // Favorilerde mi kontrol et
  Future<bool> isFavorite(String placeId) async {
    final prefs = await SharedPreferences.getInstance();
    List<String> favorites = prefs.getStringList(_favoritesKey) ?? [];
    return favorites.contains(placeId);
  }

  // Tüm favorileri getir
  Future<List<String>> getFavorites() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getStringList(_favoritesKey) ?? [];
  }

  // Favorileri toggle et
  Future<bool> toggleFavorite(String placeId) async {
    bool isFav = await isFavorite(placeId);
    if (isFav) {
      await removeFavorite(placeId);
      return false;
    } else {
      await addFavorite(placeId);
      return true;
    }
  }
}
