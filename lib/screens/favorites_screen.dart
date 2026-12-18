import 'package:flutter/material.dart';

import '../models/meal.dart';
import '../services/meal_api.dart';
import '../services/favorites_service.dart';
import 'meal_details_screen.dart';

class FavoritesScreen extends StatefulWidget {
  const FavoritesScreen({super.key});

  @override
  State<FavoritesScreen> createState() => _FavoritesScreenState();
}

class _FavoritesScreenState extends State<FavoritesScreen> {
  final MealApi mealApi = MealApi();
  final FavoritesService favoritesService = FavoritesService();

  List<Meal> favoriteMeals = [];
  bool isLoading = true;
  String? errorMessage;

  @override
  void initState() {
    super.initState();
    loadFavorites();
  }

  Future<void> loadFavorites() async {
    setState(() {
      isLoading = true;
      errorMessage = null;
    });

    try {
      final favoriteIds = await favoritesService.getFavorites();

      final meals = await Future.wait(
        favoriteIds.map((id) => mealApi.fetchMealDetails(id)),
      );

      if (!mounted) return;

      setState(() {
        favoriteMeals = meals;
        isLoading = false;
      });
    } catch (e) {
      if (!mounted) return;

      setState(() {
        errorMessage = 'Could not load your favorite recipes.';
        isLoading = false;
      });
    }
  }

  Future<void> removeFavorite(String mealId) async {
    await favoritesService.removeFavorite(mealId);

    if (!mounted) return;

    setState(() {
      favoriteMeals.removeWhere((meal) => meal.id == mealId);
    });

    ScaffoldMessenger.of(context)
        .showSnackBar(const SnackBar(content: Text('Removed from favorites')));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'My Favorites',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: const Color(0xFFFFF9F2),
      ),
      body: _buildBody(),
    );
  }

  Widget _buildBody() {
    if (isLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    if (errorMessage != null) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(errorMessage!),
            const SizedBox(height: 12),
            ElevatedButton(
              onPressed: loadFavorites,
              child: const Text('Try Again'),
            ),
          ],
        ),
      );
    }

    if (favoriteMeals.isEmpty) {
      return const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.favorite_border, size: 70, color: Colors.grey),
            SizedBox(height: 16),
            Text(
              'No favorite recipes yet',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 8),
            Text('Tap the heart on a recipe to save it.'),
          ],
        ),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: favoriteMeals.length,
      itemBuilder: (context, index) {
        final meal = favoriteMeals[index];

        return Card(
          margin: const EdgeInsets.only(bottom: 14),
          clipBehavior: Clip.antiAlias,
          child: ListTile(
            contentPadding: const EdgeInsets.all(10),
            leading: ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: Image.network(
                meal.image,
                width: 75,
                height: 75,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return const SizedBox(
                    width: 75,
                    height: 75,
                    child: Icon(Icons.broken_image, size: 35),
                  );
                },
              ),
            ),
            title: Text(
              meal.name,
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            subtitle: Text(meal.category),
            trailing: IconButton(
              icon: const Icon(Icons.favorite, color: Colors.red),
              onPressed: () => removeFavorite(meal.id),
            ),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => MealDetailsScreen(mealId: meal.id),
                ),
              );
            },
          ),
        );
      },
    );
  }
}
