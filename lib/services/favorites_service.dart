import 'package:shared_preferences/shared_preferences.dart';

class FavoritesService {
  static const String _favoritesKey = 'favorite_meals';

  // Get all favorite recipe IDs
  Future<List<String>> getFavorites() async {
    final prefs = await SharedPreferences.getInstance();

    return prefs.getStringList(_favoritesKey) ?? [];
  }

  // Check whether a recipe is already a favorite
  Future<bool> isFavorite(String mealId) async {
    final favorites = await getFavorites();

    return favorites.contains(mealId);
  }

  // Add a recipe to favorites
  Future<void> addFavorite(String mealId) async {
    final prefs = await SharedPreferences.getInstance();
    final favorites = prefs.getStringList(_favoritesKey) ?? [];

    if (!favorites.contains(mealId)) {
      favorites.add(mealId);
      await prefs.setStringList(_favoritesKey, favorites);
    }
  }

  // Remove a recipe from favorites
  Future<void> removeFavorite(String mealId) async {
    final prefs = await SharedPreferences.getInstance();
    final favorites = prefs.getStringList(_favoritesKey) ?? [];

    favorites.remove(mealId);
    await prefs.setStringList(_favoritesKey, favorites);
  }

  // Toggle favorite status
  Future<void> toggleFavorite(String mealId) async {
    if (await isFavorite(mealId)) {
      await removeFavorite(mealId);
    } else {
      await addFavorite(mealId);
    }
  }
}
