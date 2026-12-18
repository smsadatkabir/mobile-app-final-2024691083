import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/category.dart';
import '../models/meal.dart';

class MealApi {
  static const String baseUrl = 'https://www.themealdb.com/api/json/v1/1';

  // Get all food categories
  Future<List<Category>> fetchCategories() async {
    final url = Uri.parse('$baseUrl/categories.php');
    final response = await http.get(url);

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      final List categoriesJson = data['categories'];

      return categoriesJson.map((item) {
        return Category.fromJson(item);
      }).toList();
    } else {
      throw Exception('Failed to load categories');
    }
  }

  // Get meals by category
  Future<List<Meal>> fetchMealsByCategory(String categoryName) async {
    final url = Uri.parse(
      '$baseUrl/filter.php?c=${Uri.encodeComponent(categoryName)}',
    );

    final response = await http.get(url);

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);

      if (data['meals'] == null) return [];

      final List mealsJson = data['meals'];

      return mealsJson.map((item) {
        return Meal.fromJson(item);
      }).toList();
    } else {
      throw Exception('Failed to load meals');
    }
  }

  // Get complete recipe details by meal ID
  Future<Meal> fetchMealDetails(String mealId) async {
    final url = Uri.parse('$baseUrl/lookup.php?i=$mealId');
    final response = await http.get(url);

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      final List meals = data['meals'] ?? [];

      if (meals.isNotEmpty) {
        return Meal.fromJson(meals[0]);
      }

      throw Exception('Meal not found');
    } else {
      throw Exception('Failed to load meal details');
    }
  }

  // Search meals by name
  Future<List<Meal>> searchMeals(String query) async {
    final url = Uri.parse(
      '$baseUrl/search.php?s=${Uri.encodeComponent(query)}',
    );

    final response = await http.get(url);

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);

      if (data['meals'] == null) return [];

      final List mealsJson = data['meals'];

      return mealsJson.map((item) {
        return Meal.fromJson(item);
      }).toList();
    } else {
      throw Exception('Failed to search recipes');
    }
  }
}
