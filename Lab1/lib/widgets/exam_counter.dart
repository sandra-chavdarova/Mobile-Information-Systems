import 'package:material_ui/material_ui.dart';

class ExamCounter extends StatelessWidget {
  final int count;

  const ExamCounter({super.key, required this.count});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        border: Border(top: BorderSide(color: Colors.grey, width: 1.5)),
        color: Colors.yellow[200],
      ),
      padding: const EdgeInsets.all(16),
      width: double.infinity,
      child: Text(
        'Вкупно испити: $count',
        textAlign: TextAlign.center,
        style: const TextStyle(
          color: Colors.black,
          fontSize: 16,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}
