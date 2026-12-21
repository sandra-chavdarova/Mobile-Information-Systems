import 'package:material_ui/material_ui.dart';

class RandomMealButton extends StatelessWidget {
  final VoidCallback onTap;

  const RandomMealButton({super.key, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12),
        child: Row(
          children: const [
            Icon(Icons.shuffle, size: 14,),
            SizedBox(width: 5),
            Text('Random Meal', style: TextStyle(fontSize: 14)),
          ],
        ),
      ),
    );
  }
}
