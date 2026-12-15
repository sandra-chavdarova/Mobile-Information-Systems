import 'package:material_ui/material_ui.dart';

import '../models/exam.dart';
import '../widgets/exam_details.dart';

class ExamDetailScreen extends StatelessWidget {
  const ExamDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final exam = ModalRoute.of(context)!.settings.arguments as Exam;

    return Scaffold(
      backgroundColor: Colors.purple[50],
      appBar: AppBar(
        title: const Text('Детали за испитот'),
        centerTitle: true,
        backgroundColor: Colors.purple[50],
      ),
      body: Padding(
        padding: const EdgeInsets.only(top: 30),
        child: Align(
          alignment: Alignment.topCenter,
          child: ExamDetailsCard(exam: exam),
        ),
      ),
    );
  }
}
