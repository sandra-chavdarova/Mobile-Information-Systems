import 'package:material_ui/material_ui.dart';

import '../models/category.dart';
import '../services/meal_service.dart';
import '../widgets/category_list.dart';
import '../widgets/random_meal.dart';
import '../widgets/search_field.dart';

// import '../services/notification_service.dart';

class CategoriesScreen extends StatefulWidget {
  const CategoriesScreen({super.key});

  @override
  State<CategoriesScreen> createState() => _CategoriesScreenState();
}

class _CategoriesScreenState extends State<CategoriesScreen> {
  late final List<Category> _categories;
  List<Category> _filteredCategories = [];

  bool _isLoading = true;

  final MealService _mealService = MealService();
  final TextEditingController _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _loadCategories();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Meal Categories'),
        actions: [
          IconButton(
            icon: const Icon(Icons.favorite),
            onPressed: () {
              Navigator.pushNamed(context, '/favorites');
            },
          ),
          RandomMealButton(onTap: _loadRandomMeal),

          // IconButton(
          //   icon: const Icon(Icons.notifications),
          //   onPressed: () {
          //     NotificationService.instance.showTestNotification();
          //   },
          // ),
        ],
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : Column(
              children: [
                SearchField(
                  controller: _searchController,
                  hintText: 'Search categories by name...',
                  onChanged: _filterCategories,
                ),
                Expanded(
                  child: _filteredCategories.isEmpty
                      ? const Center(
                          child: Text(
                            'No categories found',
                            style: TextStyle(fontSize: 18),
                          ),
                        )
                      : CategoryList(
                          categories: _filteredCategories,
                          onCategoryTap: (category) {
                            Navigator.pushNamed(
                              context,
                              '/meals',
                              arguments: category,
                            );
                          },
                        ),
                ),
              ],
            ),
    );
  }

  void _loadCategories() async {
    final categories = await _mealService.getCategories();

    setState(() {
      _categories = categories;
      _filteredCategories = categories;
      _isLoading = false;
    });
  }

  void _filterCategories(String query) {
    setState(() {
      if (query.isEmpty) {
        _filteredCategories = _categories;
      } else {
        _filteredCategories = _categories
            .where(
              (category) =>
                  category.name.toLowerCase().contains(query.toLowerCase()),
            )
            .toList();
      }
    });
  }

  void _loadRandomMeal() async {
    final meal = await _mealService.getRandomMeal();

    if (meal != null && mounted) {
      Navigator.pushNamed(context, '/details', arguments: meal);
    }
  }
}
