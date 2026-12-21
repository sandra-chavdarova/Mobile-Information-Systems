import 'package:material_ui/material_ui.dart';

import '../models/meal.dart';
import 'detail_image.dart';
import 'detail_title.dart';
import 'detail_data.dart';

class MealDetailsCard extends StatelessWidget {
  final Meal meal;

  const MealDetailsCard({super.key, required this.meal});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      physics: const BouncingScrollPhysics(),
      child: Column(
        children: [
          DetailImage(image: meal.image),
          const SizedBox(height: 16),

          DetailTitle(name: meal.name),
          const SizedBox(height: 16),

          DetailData(
            ingredients: meal.ingredients,
            instructions: meal.instructions,
            youtube: meal.youtube,
          ),
        ],
      ),
    );
  }
}
