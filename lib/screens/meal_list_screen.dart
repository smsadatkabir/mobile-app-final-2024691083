import 'package:flutter/material.dart';

import '../models/meal.dart';
import '../services/meal_api.dart';
import 'meal_details_screen.dart';

class MealListScreen extends StatefulWidget {
  final String categoryName;

  const MealListScreen({super.key, required this.categoryName});

  @override
  State<MealListScreen> createState() => _MealListScreenState();
}

class _MealListScreenState extends State<MealListScreen> {
  final MealApi mealApi = MealApi();

  List<Meal> meals = [];

  bool isLoading = true;
  String errorMessage = '';

  @override
  void initState() {
    super.initState();
    loadMeals();
  }

  Future<void> loadMeals() async {
    setState(() {
      isLoading = true;
      errorMessage = '';
    });

    try {
      final result = await mealApi.fetchMealsByCategory(widget.categoryName);

      if (!mounted) return;

      setState(() {
        meals = result;
        isLoading = false;
      });
    } catch (e) {
      if (!mounted) return;

      setState(() {
        errorMessage = 'Unable to load recipes. Please try again.';
        isLoading = false;
      });
    }
  }

  // Open recipe details
  void openMealDetails(Meal meal) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => MealDetailsScreen(mealId: meal.id),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFF9F2),

      appBar: AppBar(
        title: Text(widget.categoryName),
        backgroundColor: const Color(0xFFFFF9F2),
      ),

      body: isLoading
          ? const Center(
              child: CircularProgressIndicator(color: Color(0xFFFF8A3D)),
            )
          : errorMessage.isNotEmpty
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(errorMessage),
                  const SizedBox(height: 15),
                  ElevatedButton(
                    onPressed: loadMeals,
                    child: const Text('Retry'),
                  ),
                ],
              ),
            )
          : meals.isEmpty
          ? const Center(child: Text('No recipes found.'))
          : RefreshIndicator(
              onRefresh: loadMeals,

              child: ListView.builder(
                padding: const EdgeInsets.all(16),
                itemCount: meals.length,

                itemBuilder: (context, index) {
                  final meal = meals[index];

                  return Card(
                    color: Colors.white,
                    margin: const EdgeInsets.only(bottom: 15),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(18),
                    ),

                    child: InkWell(
                      borderRadius: BorderRadius.circular(18),

                      onTap: () {
                        openMealDetails(meal);
                      },

                      child: Padding(
                        padding: const EdgeInsets.all(10),

                        child: Row(
                          children: [
                            ClipRRect(
                              borderRadius: BorderRadius.circular(12),

                              child: Image.network(
                                meal.image,
                                width: 105,
                                height: 100,
                                fit: BoxFit.cover,

                                errorBuilder: (context, error, stackTrace) {
                                  return Container(
                                    width: 105,
                                    height: 100,
                                    color: Colors.orange.shade50,
                                    child: const Icon(
                                      Icons.broken_image,
                                      color: Colors.orange,
                                      size: 35,
                                    ),
                                  );
                                },
                              ),
                            ),

                            const SizedBox(width: 15),

                            Expanded(
                              child: Text(
                                meal.name,
                                style: const TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),

                            const Icon(
                              Icons.arrow_forward_ios,
                              size: 16,
                              color: Colors.grey,
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
    );
  }
}
