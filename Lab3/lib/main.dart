import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:material_ui/material_ui.dart';
import 'package:firebase_core/firebase_core.dart';

import 'firebase_options.dart';

import 'screens/categories.dart';
import 'screens/meals.dart';
import 'screens/meal_details.dart';
import 'screens/favorites.dart';
import 'screens/random_meal.dart';

import 'services/favorites_service.dart';
import 'services/notification_service.dart';

final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  // FCM
  await NotificationService.instance.registerFCM();
  //

  await FavoritesService.instance.init();

  final openedFromNotification = await NotificationService.instance.initialize(
    onRandomMealTap: () {
      navigatorKey.currentState?.pushNamed('/random');
    },
  );

  await NotificationService.instance.scheduleDailyReminder();

  runApp(const MyApp());

  if (openedFromNotification) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      navigatorKey.currentState?.pushNamed('/random');
    });
  }
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      navigatorKey: navigatorKey,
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
      initialRoute: '/',
      routes: {
        '/': (context) => const CategoriesScreen(),
        '/meals': (context) => const MealsScreen(),
        '/details': (context) => const MealDetailsScreen(),
        '/favorites': (context) => const FavoritesScreen(),
        '/random': (context) => const RandomMealScreen(),
      },
    );
  }
}
