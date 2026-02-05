import 'package:flutter/material.dart';
import 'theme.dart';
import 'screens/login.dart';

void main() {
  runApp(const GPACalculator());
}

class GPACalculator extends StatelessWidget {
  const GPACalculator({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: AppTheme.darkPinkTheme,
      home: LoginScreen(),
    );
  }
}
