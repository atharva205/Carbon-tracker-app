import 'package:flutter/material.dart';
import 'screens/input_screen.dart';
import 'theme.dart';

void main() {
  runApp(const CarbonApp());
}

class CarbonApp extends StatelessWidget {
  const CarbonApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Carbon Tracker',
      theme: appTheme,
      home: const InputScreen(),
    );
  }
}
