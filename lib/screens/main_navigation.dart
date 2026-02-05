import 'package:flutter/material.dart';
import 'home.dart';
import 'modules.dart';
import 'predict.dart';
import 'progress.dart';

class MainNavigation extends StatefulWidget {
  final String username;
  const MainNavigation({super.key, required this.username});

  @override
  State<MainNavigation> createState() => _MainNavigationState();
}

class _MainNavigationState extends State<MainNavigation> {
  int index = 0;

  @override
  Widget build(BuildContext context) {
    final screens = [
      HomeScreen(username: widget.username),
      ModulesScreen(username: widget.username),
      const PredictScreen(),
      ProgressScreen(username: widget.username),
    ];

    return Scaffold(
      body: screens[index],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: index,
        onTap: (i) => setState(() => index = i),
        selectedItemColor: Colors.pinkAccent,
        type: BottomNavigationBarType.fixed,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
          BottomNavigationBarItem(icon: Icon(Icons.add), label: "Modules"),
          BottomNavigationBarItem(icon: Icon(Icons.calculate), label: "Predict"),
          BottomNavigationBarItem(icon: Icon(Icons.bar_chart), label: "Progress"),
        ],
      ),
    );
  }
}
