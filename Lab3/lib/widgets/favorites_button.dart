import 'package:material_ui/material_ui.dart';

import '../models/meal.dart';
import '../services/favorites_service.dart';

class FavoriteButton extends StatelessWidget {
  final Meal meal;

  const FavoriteButton({super.key, required this.meal});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: Colors.white,
        shape: BoxShape.circle,
      ),
      child: AnimatedBuilder(
        animation: FavoritesService.instance,
        builder: (context, child) {
          final isFavorite = FavoritesService.instance.isFavorite(meal.id);

          return IconButton(
            icon: Icon(
              isFavorite ? Icons.favorite : Icons.favorite_border,
              color: isFavorite ? Colors.red : Colors.black54,
            ),
            onPressed: () {
              FavoritesService.instance.toggleFavorite(meal);
            },
          );
        },
      ),
    );
  }
}
