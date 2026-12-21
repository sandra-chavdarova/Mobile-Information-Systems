import 'package:material_ui/material_ui.dart';

import '../models/category.dart';
import 'category_card.dart';

class CategoryList extends StatelessWidget {
  final List<Category> categories;
  final Function(Category) onCategoryTap;

  const CategoryList({
    super.key,
    required this.categories,
    required this.onCategoryTap,
  });

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: categories.length,
      itemBuilder: (context, index) {
        final category = categories[index];

        return CategoryCard(
          category: category,
          onTap: () => onCategoryTap(category),
        );
      },
      physics: const BouncingScrollPhysics(),
    );
  }
}
