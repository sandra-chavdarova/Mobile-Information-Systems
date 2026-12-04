import 'package:flutter/material.dart';

import '../models/exam.dart';

class ExamDetailsCard extends StatelessWidget {
  final Exam exam;

  const ExamDetailsCard({super.key, required this.exam});

  @override
  Widget build(BuildContext context) {
    final difference = exam.dateTime.difference(DateTime.now());
    final days = difference.inDays;
    final hours = difference.inHours % 24;

    return Card(
      elevation: 3,
      shadowColor: Colors.grey,
      margin: const EdgeInsets.all(20),
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                exam.subject,
                style: const TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const Divider(height: 30),
              Row(
                children: [
                  Icon(Icons.calendar_month, size: 16),
                  const SizedBox(width: 8),
                  Text(
                    'Датум: ${exam.dateTime.day.toString().padLeft(2, '0')}.'
                        '${exam.dateTime.month.toString().padLeft(2, '0')}.'
                        '${exam.dateTime.year}',
                    style: TextStyle(fontSize: 15),
                  ),
                ],
              ),
              Row(
                children: [
                  Icon(Icons.access_time, size: 16),
                  const SizedBox(width: 8),
                  Text(
                    'Време: ${exam.dateTime.hour}:${exam.dateTime.minute.toString().padLeft(2, '0')}',
                    style: TextStyle(fontSize: 15),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Icon(Icons.meeting_room, size: 16),
                  const SizedBox(width: 8),
                  const Text(
                    'Простории:',
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
                  ),
                ],
              ),
              for (final room in exam.rooms) Text(room),
              const SizedBox(height: 16),
              Row(
                children: [
                  Icon(Icons.hourglass_bottom_sharp, size: 16),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      exam.dateTime.isBefore(DateTime.now())
                          ? 'Испитот е поминат'
                          : 'Преостанато време: $days дена, $hours часа',
                      style: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
