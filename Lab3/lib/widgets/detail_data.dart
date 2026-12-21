import 'package:material_ui/material_ui.dart';

import 'detail_youtube_button.dart';

class DetailData extends StatelessWidget {
  final List<Map<String, String>> ingredients;
  final String? instructions;
  final String? youtube;

  const DetailData({
    super.key,
    required this.ingredients,
    required this.instructions,
    required this.youtube,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.purple.shade50,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Ingredients',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),

            ...ingredients.map(
              (item) => Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: Text('${item['measure']} ${item['ingredient']}'),
              ),
            ),

            const SizedBox(height: 24),

            const Text(
              'Instructions',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),

            Text(instructions ?? 'No instructions available.'),
            const SizedBox(height: 20),
            Center(child: DetailYoutubeButton(youtube: youtube)),
          ],
        ),
      ),
    );
  }
}
