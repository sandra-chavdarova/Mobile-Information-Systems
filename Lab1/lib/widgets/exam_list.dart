import 'package:material_ui/material_ui.dart';

import '../models/exam.dart';
import 'exam_card.dart';
import '../screens/exam_details.dart';

class ExamList extends StatelessWidget {
  final List<Exam> exams;

  const ExamList({super.key, required this.exams});

  @override
  Widget build(BuildContext context) {
    final sortedExams = List<Exam>.from(exams);

    sortedExams.sort((a, b) {
      return a.dateTime.compareTo(b.dateTime);
    });

    return ListView.builder(
      physics: const BouncingScrollPhysics(),
      itemCount: sortedExams.length,
      itemBuilder: (context, index) {
        final exam = sortedExams[index];

        return ExamCard(
          exam: exam,
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => ExamDetailScreen(exam: exam),
              ),
            );
          },
        );
      },
    );
  }
}
