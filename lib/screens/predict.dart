import 'package:flutter/material.dart';

class PredictScreen extends StatefulWidget {
  const PredictScreen({super.key});

  @override
  State<PredictScreen> createState() => _PredictScreenState();
}

class _PredictScreenState extends State<PredictScreen> {
  final current = TextEditingController();
  final target = TextEditingController();
  String result = "";

  void calculate() {
    final c = double.parse(current.text);
    final t = double.parse(target.text);
    setState(() {
      result = c >= t
          ? "You are above target GPA 🎉"
          : "You need ${(t - c).toStringAsFixed(2)} GPA more";
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Predict GPA")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(children: [
          TextField(controller: current, decoration: const InputDecoration(labelText: "Current GPA")),
          TextField(controller: target, decoration: const InputDecoration(labelText: "Target GPA")),
          ElevatedButton(onPressed: calculate, child: const Text("Calculate")),
          Text(result),
        ]),
      ),
    );
  }
}
