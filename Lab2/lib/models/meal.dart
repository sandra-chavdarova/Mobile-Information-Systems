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
    : id = data['idMeal'],
      name = data['strMeal'],
      image = data['strMealThumb'],
      category = data['strCategory'],
      instructions = data['strInstructions'],
      youtube = data['strYoutube'],
      ingredients = _parseIngredients(data);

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
