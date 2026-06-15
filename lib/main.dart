import 'package:flutter/material.dart';
import 'screens/calculator_screen.dart';

void main() {
  runApp(const CasioCalculatorApp());
}

class CasioCalculatorApp extends StatelessWidget {
  const CasioCalculatorApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'fx-991 ES PLUS',
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: const Color(0xFF1A1A2E),
        colorScheme: const ColorScheme.dark(
          primary: Colors.deepOrange,
        ),
      ),
      home: const CalculatorScreen(),
    );
  }
}