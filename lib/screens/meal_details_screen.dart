import 'package:flutter/material.dart';

import '../models/meal.dart';
import '../services/meal_api.dart';
import '../services/favorites_service.dart';

class MealDetailsScreen extends StatefulWidget {
  final String mealId;

  const MealDetailsScreen({super.key, required this.mealId});

  @override
  State<MealDetailsScreen> createState() => _MealDetailsScreenState();
}

class _MealDetailsScreenState extends State<MealDetailsScreen> {
  final MealApi mealApi = MealApi();
  final FavoritesService favoritesService = FavoritesService();

  Meal? meal;
  bool isLoading = true;
  bool isFavorite = false;
  bool isUpdatingFavorite = false;
  String errorMessage = '';

  @override
  void initState() {
    super.initState();
    loadMeal();
  }

  Future<void> loadMeal() async {
    try {
      final result = await mealApi.fetchMealDetails(widget.mealId);
      final favoriteStatus = await favoritesService.isFavorite(widget.mealId);

      if (!mounted) return;

      setState(() {
        meal = result;
        isFavorite = favoriteStatus;
        isLoading = false;
      });
    } catch (e) {
      if (!mounted) return;

      setState(() {
        errorMessage = 'Unable to load recipe. Please try again.';
        isLoading = false;
      });
    }
  }

  Future<void> toggleFavorite() async {
    if (isUpdatingFavorite) return;

    setState(() {
      isUpdatingFavorite = true;
    });

    try {
      await favoritesService.toggleFavorite(widget.mealId);

      final newStatus = await favoritesService.isFavorite(widget.mealId);

      if (!mounted) return;

      setState(() {
        isFavorite = newStatus;
        isUpdatingFavorite = false;
      });

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            isFavorite ? 'Added to Favorites!' : 'Removed from Favorites!',
          ),
          duration: const Duration(seconds: 2),
        ),
      );
    } catch (e) {
      if (!mounted) return;

      setState(() {
        isUpdatingFavorite = false;
      });

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Could not update Favorites.')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFF9F2),

      appBar: AppBar(
        title: const Text('Recipe Details'),
        backgroundColor: const Color(0xFFFFF9F2),
        actions: [
          if (meal != null)
            IconButton(
              onPressed: isUpdatingFavorite ? null : toggleFavorite,
              icon: Icon(
                isFavorite ? Icons.favorite : Icons.favorite_border,
                color: const Color(0xFFFF8A3D),
                size: 28,
              ),
              tooltip: isFavorite
                  ? 'Remove from Favorites'
                  : 'Add to Favorites',
            ),
        ],
      ),

      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : errorMessage.isNotEmpty
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(errorMessage),
                  ElevatedButton(
                    onPressed: () {
                      setState(() {
                        isLoading = true;
                        errorMessage = '';
                      });
                      loadMeal();
                    },
                    child: const Text('Try Again'),
                  ),
                ],
              ),
            )
          : meal == null
          ? const Center(child: Text('Recipe not found'))
          : SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Image.network(
                    'https://example.com/broken-image-test.jpg',
                    width: double.infinity,
                    height: 250,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) {
                      return Container(
                        width: double.infinity,
                        height: 250,
                        color: Colors.grey.shade200,
                        child: const Icon(
                          Icons.broken_image,
                          size: 60,
                          color: Colors.grey,
                        ),
                      );
                    },
                  ),

                  Padding(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          meal!.name,
                          style: const TextStyle(
                            fontSize: 25,
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        const SizedBox(height: 10),

                        Text(
                          '${meal!.category} • ${meal!.area}',
                          style: const TextStyle(
                            color: Colors.grey,
                            fontSize: 15,
                          ),
                        ),

                        const SizedBox(height: 25),

                        const Text(
                          'Ingredients',
                          style: TextStyle(
                            fontSize: 21,
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        const SizedBox(height: 12),

                        ...List.generate(
                          meal!.ingredients.length,
                          (index) => Padding(
                            padding: const EdgeInsets.symmetric(vertical: 7),
                            child: Row(
                              children: [
                                const Icon(
                                  Icons.check_circle,
                                  color: Color(0xFFFF8A3D),
                                ),
                                const SizedBox(width: 10),
                                Expanded(
                                  child: Text(
                                    '${meal!.measures[index]} ${meal!.ingredients[index]}',
                                    style: const TextStyle(fontSize: 15),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),

                        const SizedBox(height: 25),

                        const Text(
                          'Instructions',
                          style: TextStyle(
                            fontSize: 21,
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        const SizedBox(height: 12),

                        Text(
                          meal!.instructions,
                          style: const TextStyle(fontSize: 15, height: 1.6),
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
