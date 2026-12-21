import 'package:material_ui/material_ui.dart';

import '../services/favorites_service.dart';
import '../widgets/meals_grid.dart';

class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Favorite Meals')),
      body: AnimatedBuilder(
        animation: FavoritesService.instance,
        builder: (context, child) {
          final favorites = FavoritesService.instance.favorites;

          if (favorites.isEmpty) {
            return const Center(
              child: Text(
                'You have no favorite meals yet.',
                style: TextStyle(fontSize: 18),
              ),
            );
          }

          return MealGrid(meals: favorites);
        },
      ),
    );
  }
}
