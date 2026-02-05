import 'package:flutter/material.dart';
import '../database/db_helper.dart';

class ModulesScreen extends StatefulWidget {
  final String username;
  const ModulesScreen({super.key, required this.username});

  @override
  State<ModulesScreen> createState() => _ModulesScreenState();
}

class _ModulesScreenState extends State<ModulesScreen> {
  final nameCtrl = TextEditingController();
  final yearCtrl = TextEditingController();
  final creditCtrl = TextEditingController();
  String grade = "A";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Add Module")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: yearCtrl,
              decoration: const InputDecoration(labelText: "Year"),
            ),
            TextField(
              controller: nameCtrl,
              decoration: const InputDecoration(labelText: "Course Name"),
            ),
            TextField(
              controller: creditCtrl,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: "Credit"),
            ),
            const SizedBox(height: 10),
            DropdownButton<String>(
              value: grade,
              isExpanded: true,
              items: ["A", "B", "C", "D", "F"]
                  .map(
                    (g) => DropdownMenuItem(
                      value: g,
                      child: Text(g),
                    ),
                  )
                  .toList(),
              onChanged: (v) => setState(() => grade = v!),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              child: const Text("Add Course"),
              onPressed: () async {
                if (yearCtrl.text.isEmpty ||
                    nameCtrl.text.isEmpty ||
                    creditCtrl.text.isEmpty) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text("Fill all fields")),
                  );
                  return;
                }

                await DBHelper.addModule(
                  widget.username,
                  yearCtrl.text.trim(),
                  nameCtrl.text.trim(),
                  int.parse(creditCtrl.text),
                  grade,
                );

                // 🔥 THIS IS THE MAGIC LINE
                Navigator.pop(context, true);
              },
            ),
          ],
        ),
      ),
    );
  }
}
