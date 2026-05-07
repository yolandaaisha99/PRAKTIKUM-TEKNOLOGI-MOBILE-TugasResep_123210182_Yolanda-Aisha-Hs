import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'models/meal.dart';
import 'services/auth_service.dart';
import 'utils/app_theme.dart';
import 'screens/auth/login_screen.dart';
import 'screens/home/main_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Hive.initFlutter();
  Hive.registerAdapter(MealAdapter());
  await Hive.openBox<Meal>('favorites');

  final isLoggedIn = await AuthService.isLoggedIn();

  runApp(ResepKuApp(isLoggedIn: isLoggedIn));
}

class ResepKuApp extends StatelessWidget {
  final bool isLoggedIn;

  const ResepKuApp({super.key, required this.isLoggedIn});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'ResepKu',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.theme,
      home: isLoggedIn ? const MainScreen() : const LoginScreen(),
    );
  }
}
