import 'package:material_ui/material_ui.dart';

import 'screens/categories.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Meal App',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.purple),
        appBarTheme: AppBarTheme(
          backgroundColor: Colors.purple.shade50,
          foregroundColor: Colors.black,
        ),
        cardTheme: CardThemeData(color: Colors.purple.shade50),
        useMaterial3: true,
      ),
      home: const CategoriesScreen(),
    );
  }
}
