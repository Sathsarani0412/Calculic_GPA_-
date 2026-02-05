import 'package:flutter/material.dart';
import '../database/db_helper.dart';

class ProgressScreen extends StatefulWidget {
  final String username;
  const ProgressScreen({super.key, required this.username});

  @override
  State<ProgressScreen> createState() => _ProgressScreenState();
}

class _ProgressScreenState extends State<ProgressScreen> {
  String best = "-";
  String worst = "-";

  double gradePoint(String grade) {
    const Map<String, double> map = {
      'A': 4.0,
      'B': 3.0,
      'C': 2.0,
      'D': 1.0,
      'F': 0.0,
    };
    return map[grade] ?? 0.0;
  }

  Future<void> load() async {
    final modules = await DBHelper.getModules(widget.username);
    if (modules.isEmpty) return;

    modules.sort(
      (a, b) =>
          gradePoint(b['grade']).compareTo(gradePoint(a['grade'])),
    );

    setState(() {
      best = modules.first['name'];
      worst = modules.last['name'];
    });
  }

  @override
  void initState() {
    super.initState();
    load();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Progress Report")),
      body: Column(
        children: [
          const SizedBox(height: 20),
          ListTile(
            leading: const Icon(Icons.star, color: Colors.green),
            title: const Text("Best Subject"),
            subtitle: Text(best),
          ),
          ListTile(
            leading: const Icon(Icons.trending_down, color: Colors.red),
            title: const Text("Needs Improvement"),
            subtitle: Text(worst),
          ),
        ],
      ),
    );
  }
}
