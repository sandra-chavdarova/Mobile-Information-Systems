import 'package:material_ui/material_ui.dart';

import '../models/meal.dart';
import '../services/meal_service.dart';
import '../widgets/meal_details_card.dart';

class MealDetailsScreen extends StatefulWidget {
  const MealDetailsScreen({super.key});

  @override
  State<MealDetailsScreen> createState() => _MealDetailsScreenState();
}

class _MealDetailsScreenState extends State<MealDetailsScreen> {
  final MealService _mealService = MealService();

  Meal? _meal;
  bool _isLoading = true;

  late Meal selectedMeal;

  bool _hasLoaded = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    if (!_hasLoaded) {
      _hasLoaded = true;

      selectedMeal = ModalRoute.of(context)!.settings.arguments as Meal;

      _loadMealDetails();
    }
  }

  Future<void> _loadMealDetails() async {
    final meal = await _mealService.getMealDetails(selectedMeal.id);

    if (!mounted) return;

    setState(() {
      _meal = meal;
      _isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(title: Text(selectedMeal.name)),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : _meal == null
          ? const Center(child: Text('Could not load meal details'))
          : MealDetailsCard(meal: _meal!),
    );
  }
}
