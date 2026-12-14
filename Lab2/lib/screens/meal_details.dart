import 'package:material_ui/material_ui.dart';

import '../models/meal.dart';
import '../services/meal_service.dart';
import '../widgets/meal_details_card.dart';

class MealDetailsScreen extends StatefulWidget {
  final Meal meal;

  const MealDetailsScreen({super.key, required this.meal});

  @override
  State<MealDetailsScreen> createState() => _MealDetailsScreenState();
}

class _MealDetailsScreenState extends State<MealDetailsScreen> {
  final MealService _mealService = MealService();

  Meal? _meal;
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadMealDetails();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.meal.name)),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : _meal == null
          ? const Center(child: Text('Could not load meal details'))
          : SingleChildScrollView(
              padding: const EdgeInsets.all(12),
              child: MealDetailsCard(meal: _meal!),
            ),
    );
  }

  void _loadMealDetails() async {
    final meal = await _mealService.getMealDetails(widget.meal.id);

    setState(() {
      _meal = meal;
      _isLoading = false;
    });
  }
}
