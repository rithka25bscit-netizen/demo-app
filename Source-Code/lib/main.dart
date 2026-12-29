import 'package:flutter/material.dart';
import 'screens/login_screen.dart';
import 'state/mealiva_state.dart';

void main() {
  runApp(const MealivaApp());
}

class MealivaApp extends StatefulWidget {
  const MealivaApp({super.key});

  @override
  State<MealivaApp> createState() => _MealivaAppState();
}

class _MealivaAppState extends State<MealivaApp> {
  final MealivaState _state = MealivaState();

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Mealiva',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF2E7D32),
          primary: const Color(0xFF2E7D32),
        ),
        scaffoldBackgroundColor: const Color(0xFFFAFAFA),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF2E7D32),
          foregroundColor: Colors.white,
          elevation: 0,
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFF2E7D32),
            foregroundColor: Colors.white,
            padding: const EdgeInsets.symmetric(vertical: 12),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
            ),
          ),
        ),
        useMaterial3: true,
      ),
      home: LoginScreen(state: _state),
    );
  }
}
