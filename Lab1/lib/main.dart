import 'package:material_ui/material_ui.dart';

import 'screens/exam_list.dart';
import 'screens/exam_details.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: '/',
      routes: {
        '/': (context) => const ExamListScreen(),
        '/details': (context) => const ExamDetailScreen(),
      },
    );
  }
}
