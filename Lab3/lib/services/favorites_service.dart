import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../models/meal.dart';

class FavoritesService extends ChangeNotifier {
  FavoritesService._();

  static final FavoritesService instance = FavoritesService._();

  static const String _favoritesKey = 'favorite_meals';

  final Map<String, Meal> _favorites = {};

  List<Meal> get favorites => _favorites.values.toList();

  bool isFavorite(String mealId) {
    return _favorites.containsKey(mealId);
  }

  Future<void> init() async {
    final prefs = await SharedPreferences.getInstance();

    final savedMeals = prefs.getStringList(_favoritesKey) ?? [];

    for (final savedMeal in savedMeals) {
      try {
        final data = jsonDecode(savedMeal) as Map<String, dynamic>;
        final meal = Meal.fromJson(data);

        _favorites[meal.id] = meal;
      } catch (e) {
        debugPrint('Error loading favorite meal: $e');
      }
    }
  }

  Future<void> toggleFavorite(Meal meal) async {
    if (_favorites.containsKey(meal.id)) {
      _favorites.remove(meal.id);
    } else {
      _favorites[meal.id] = meal;
    }

    notifyListeners();

    await _saveFavorites();
  }

  Future<void> _saveFavorites() async {
    final prefs = await SharedPreferences.getInstance();

    final savedMeals = _favorites.values
        .map((meal) => jsonEncode(meal.toJson()))
        .toList();

    await prefs.setStringList(_favoritesKey, savedMeals);
  }
}
