import 'package:material_ui/material_ui.dart';

import '../models/category.dart';
import '../models/meal.dart';
import '../services/meal_service.dart';
import '../widgets/meals_grid.dart';
import '../widgets/search_field.dart';

class MealsScreen extends StatefulWidget {
  const MealsScreen({super.key});

  @override
  State<MealsScreen> createState() => _MealsScreenState();
}

class _MealsScreenState extends State<MealsScreen> {
  final MealService _mealService = MealService();
  final TextEditingController _searchController = TextEditingController();

  late Category selectedCategory;

  late final List<Meal> _meals;
  List<Meal> _filteredMeals = [];

  bool _isLoading = true;
  bool _hasLoaded = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    if (!_hasLoaded) {
      _hasLoaded = true;

      selectedCategory = ModalRoute.of(context)!.settings.arguments as Category;

      _loadMeals();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(selectedCategory.name)),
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
                      : MealGrid(meals: _filteredMeals),
                ),
              ],
            ),
    );
  }

  void _loadMeals() async {
    final meals = await _mealService.getMealsByCategory(selectedCategory.name);

    if (!mounted) return;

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

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }
}
