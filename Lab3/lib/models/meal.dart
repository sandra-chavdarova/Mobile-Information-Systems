class Meal {
  final String id;
  final String name;
  final String image;
  final String? category;
  final String? instructions;
  final String? youtube;
  final List<Map<String, String>> ingredients;

  Meal({
    required this.id,
    required this.name,
    required this.image,
    this.category,
    this.instructions,
    this.youtube,
    this.ingredients = const [],
  });

  Meal.fromJson(Map<String, dynamic> data)
    : id = (data['idMeal'] ?? data['id'] ?? '').toString(),
      name = (data['strMeal'] ?? data['name'] ?? '').toString(),
      image = (data['strMealThumb'] ?? data['image'] ?? '').toString(),
      category =
          data['strCategory']?.toString() ?? data['category']?.toString(),
      instructions =
          data['strInstructions']?.toString() ??
          data['instructions']?.toString(),
      youtube = data['strYoutube']?.toString() ?? data['youtube']?.toString(),
      ingredients = data['ingredients'] is List
          ? (data['ingredients'] as List)
                .map((item) => Map<String, String>.from(item as Map))
                .toList()
          : _parseIngredients(data);

  Map<String, dynamic> toJson() {
    return {
      'idMeal': id,
      'strMeal': name,
      'strMealThumb': image,
      'strCategory': category,
      'strInstructions': instructions,
      'strYoutube': youtube,
      'ingredients': ingredients,
    };
  }

  static List<Map<String, String>> _parseIngredients(
    Map<String, dynamic> data,
  ) {
    List<Map<String, String>> ingredients = [];

    for (int i = 1; i <= 20; i++) {
      final ingredient = data['strIngredient$i'];
      final measure = data['strMeasure$i'];

      if (ingredient != null && ingredient.toString().trim().isNotEmpty) {
        ingredients.add({
          'ingredient': ingredient.toString().trim(),
          'measure': (measure ?? '').toString().trim(),
        });
      }
    }

    return ingredients;
  }
}
