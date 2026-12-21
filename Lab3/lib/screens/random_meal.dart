import 'package:material_ui/material_ui.dart';

import '../models/meal.dart';
import '../services/meal_service.dart';
import '../widgets/meal_details_card.dart';

class RandomMealScreen extends StatefulWidget {
  const RandomMealScreen({super.key});

  @override
  State<RandomMealScreen> createState() => _RandomMealScreenState();
}

class _RandomMealScreenState extends State<RandomMealScreen> {
  final MealService _mealService = MealService();

  late Future<Meal?> _randomMeal;

  @override
  void initState() {
    super.initState();
    _randomMeal = _mealService.getRandomMeal();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Recipe of the Day')),
      body: FutureBuilder<Meal?>(
        future: _randomMeal,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (!snapshot.hasData || snapshot.data == null) {
            return const Center(child: Text('Could not load a random meal.'));
          }

          return MealDetailsCard(meal: snapshot.data!);
        },
      ),
    );
  }
}
