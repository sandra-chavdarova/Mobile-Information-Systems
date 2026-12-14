import 'package:material_ui/material_ui.dart';

import '../models/meal.dart';
import 'meal_card.dart';

class MealGrid extends StatelessWidget {
  final List<Meal> meals;
  final Function(Meal) onMealTap;

  const MealGrid({super.key, required this.meals, required this.onMealTap});

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      padding: const EdgeInsets.all(8),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        childAspectRatio: 0.75,
      ),
      itemCount: meals.length,
      itemBuilder: (context, index) {
        final meal = meals[index];

        return MealCard(meal: meal, onTap: () => onMealTap(meal));
      },
    );
  }
}
