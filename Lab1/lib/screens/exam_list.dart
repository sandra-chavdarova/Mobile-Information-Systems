import 'package:material_ui/material_ui.dart';
import 'package:mobile_information_systems/widgets/exam_list.dart';

import '../widgets/exam_counter.dart';

import '../models/exam.dart';

final List<Exam> exams = [
  Exam(
    subject: 'Веб програмирање',
    dateTime: DateTime(2027, 1, 15, 10, 0),
    rooms: ['Лаб. 2', 'Лаб. 3'],
  ),
  Exam(
    subject: 'Структурно програмирање',
    dateTime: DateTime(2027, 1, 20, 12, 0),
    rooms: ['Лаб. 2', 'Лаб. 3', 'Лаб. 215', 'Лаб. 117', 'Лаб. 138'],
  ),
  Exam(
    subject: 'Дигитизација',
    dateTime: DateTime(2026, 12, 10, 9, 0),
    rooms: ['Лаб. 117', 'Лаб. 13'],
  ),
  Exam(
    subject: 'Објектно-ориентирано програмирање',
    dateTime: DateTime(2027, 1, 12, 11, 0),
    rooms: ['Лаб. 2', 'Лаб. 3', 'Лаб. 215', 'Лаб. 117', 'Лаб. 138'],
  ),
  Exam(
    subject: 'Бази на податоци',
    dateTime: DateTime(2027, 1, 25, 10, 0),
    rooms: ['Лаб. 215', 'Лаб. 117'],
  ),
  Exam(subject: 'Оперативни системи',
    dateTime: DateTime(2027, 1, 18, 9, 0),
    rooms: ['Лаб. 2', 'Лаб. 3', 'Лаб. 215', 'Лаб. 117'],
  ),
  Exam(
    subject: 'Алгоритми и податочни структури',
    dateTime: DateTime(2027, 1, 22, 12, 0),
    rooms: ['Лаб. 2', 'Лаб. 3', 'Лаб. 215', 'Лаб. 13'],
  ),
  Exam(
    subject: 'Компјутерски мрежи и безбедност',
    dateTime: DateTime(2027, 1, 28, 10, 0),
    rooms: ['Лаб. 13', 'Лаб. 12', 'Лаб. 215'],
  ),
  Exam(
    subject: 'Калкулус',
    dateTime: DateTime(2026, 11, 15, 12, 0),
    rooms: ['223 ФЕИТ', 'АМФ МФ', 'АМФ ФИНКИ А1'],
  ),
  Exam(
    subject: 'Вештачка интелигенција',
    dateTime: DateTime(2026, 2, 2, 9, 0),
    rooms: ['Лаб. 200АБ', 'Лаб. 200В', 'Лаб. 215'],
  ),
];

List<Exam> getSortedExams() {
  final sortedExams = List<Exam>.from(exams);
  sortedExams.sort((a, b) {
    return a.dateTime.compareTo(b.dateTime);
  });
  return sortedExams;
}

class ExamListScreen extends StatelessWidget {
  const ExamListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.purple[50],
      appBar: AppBar(
        title: const Text(
          'Распоред за испити - 231026',
          style: TextStyle(fontWeight: FontWeight.w900),
        ),
        centerTitle: true,
        backgroundColor: Colors.purple[50],
      ),
      body: ExamList(exams: exams),

      bottomNavigationBar: ExamCounter(count: exams.length),
    );
  }
}
