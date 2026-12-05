import 'package:flutter/material.dart';
import 'screens/calculator_screen.dart';

void main() {
  runApp(const VurxRedoApp());
}

class VurxRedoApp extends StatelessWidget {
  const VurxRedoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'VURx-Redo',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF142B4D),
          brightness: Brightness.light,
        ),
        useMaterial3: true,
      ),
      home: const CalculatorScreen(),
    );
  }
}
