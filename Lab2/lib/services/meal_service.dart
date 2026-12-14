import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/category.dart';
import '../models/meal.dart';

class MealService {
  static const String baseUrl = 'https://www.themealdb.com/api/json/v1/1';

  // Future<List<Category>> getCategories() async {
  //   try {
  //     final response = await http.get(Uri.parse('$baseUrl/categories.php'));
  //
  //     if (response.statusCode == 200) {
  //       final data = json.decode(response.body);
  //       final categories = data['categories'] as List;
  //
  //       return categories
  //           .map((category) => Category.fromJson(category))
  //           .toList();
  //     }
  //
  //     return [];
  //   } catch (e) {
  //     return [];
  //   }
  // }

  Future<List<Category>> getCategories() async {
    try {
      final response = await http.get(Uri.parse('$baseUrl/categories.php'));

      print('Status code: ${response.statusCode}');
      print('Response body: ${response.body}');

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        final categories = data['categories'] as List;

        return categories
            .map((category) => Category.fromJson(category))
            .toList();
      }

      return [];
    } catch (e) {
      print('Error loading categories: $e');
      return [];
    }
  }

  Future<List<Meal>> getMealsByCategory(String category) async {
    try {
      final url = Uri.parse('$baseUrl/filter.php')
          .replace(queryParameters: {'c': category});

      final response = await http.get(url);

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        final meals = data['meals'] as List;

        return meals.map((meal) => Meal.fromJson(meal)).toList();
      }
      return [];
    } catch (e) {
      return [];
    }
  }

  // Search meals by name in a category
  Future<List<Meal>> searchMeals(String query, String category) async {
    try {
      final url = Uri.parse('$baseUrl/search.php')
          .replace(queryParameters: {'s': query});

      final response = await http.get(url);

      if (response.statusCode == 200) {
        final data = json.decode(response.body);

        if (data['meals'] == null) {
          return [];
        }

        final meals = data['meals'] as List;

        return meals
            .map((meal) => Meal.fromJson(meal))
            .where(
              (meal) => meal.category?.toLowerCase() == category.toLowerCase(),
            )
            .toList();
      }

      return [];
    } catch (e) {
      return [];
    }
  }

  Future<Meal?> getMealDetails(String id) async {
    try {
      final url = Uri.parse('$baseUrl/lookup.php')
          .replace(queryParameters: {'i': id});

      final response = await http.get(url);

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        final meals = data['meals'] as List;

        if (meals.isNotEmpty) {
          return Meal.fromJson(meals.first);
        }
      }

      return null;
    } catch (e) {
      return null;
    }
  }

  Future<Meal?> getRandomMeal() async {
    try {
      final response = await http.get(Uri.parse('$baseUrl/random.php'));

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        final meals = data['meals'] as List;

        if (meals.isNotEmpty) {
          return Meal.fromJson(meals.first);
        }
      }

      return null;
    } catch (e) {
      return null;
    }
  }
}
