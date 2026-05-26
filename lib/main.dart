import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:eventflow_ai/core/theme/app_theme.dart';
import 'package:eventflow_ai/screens/login/login_screen.dart';
import 'package:eventflow_ai/screens/inventory/inventory_scanner_screen.dart';
import 'package:eventflow_ai/screens/profile/profile_screen.dart';
import 'firebase_options.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'EventFlow AI',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      initialRoute: '/',
      routes: {
        '/': (context) => const LoginScreen(),
        '/inventory': (context) => const InventoryScannerScreen(),
        '/profile': (context) => const ProfileScreen(),
      },
    );
  }
}
