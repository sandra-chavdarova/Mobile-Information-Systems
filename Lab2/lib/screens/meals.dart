import 'package:material_ui/material_ui.dart';

import '../models/category.dart';
import '../models/meal.dart';
import '../services/meal_service.dart';
import '../widgets/meals_grid.dart';
import '../widgets/search_field.dart';
import 'meal_details.dart';

class MealsScreen extends StatefulWidget {
  final Category category;

  const MealsScreen({super.key, required this.category});

  @override
  State<MealsScreen> createState() => _MealsScreenState();
}

class _MealsScreenState extends State<MealsScreen> {
  late final List<Meal> _meals;
  List<Meal> _filteredMeals = [];

  bool _isLoading = true;

  final MealService _mealService = MealService();
  final TextEditingController _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _loadMeals();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.category.name)),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : Column(
              children: [
                SearchField(
                  controller: _searchController,
                  hintText: 'Search meals by name...',
                  onChanged: _filterMeals,
                ),
                Expanded(
                  child: _filteredMeals.isEmpty
                      ? const Center(
                          child: Text(
                            'No meals found',
                            style: TextStyle(fontSize: 18),
                          ),
                        )
                      : MealGrid(
                          meals: _filteredMeals,
                          onMealTap: (meal) {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) =>
                                    MealDetailsScreen(meal: meal),
                              ),
                            );
                          },
                        ),
                ),
              ],
            ),
    );
  }

  void _loadMeals() async {
    final meals = await _mealService.getMealsByCategory(widget.category.name);

    setState(() {
      _meals = meals;
      _filteredMeals = meals;
      _isLoading = false;
    });
  }

  void _filterMeals(String query) {
    setState(() {
      if (query.isEmpty) {
        _filteredMeals = _meals;
      } else {
        _filteredMeals = _meals
            .where(
              (meal) => meal.name.toLowerCase().contains(query.toLowerCase()),
            )
            .toList();
      }
    });
  }
}
