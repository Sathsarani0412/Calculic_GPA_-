import 'package:flutter/material.dart';
import '../database/db_helper.dart';

class ModulesScreen extends StatefulWidget {
  final String username;
  const ModulesScreen({super.key, required this.username});

  @override
  State<ModulesScreen> createState() => _ModulesScreenState();
}

class _ModulesScreenState extends State<ModulesScreen> {
  final name = TextEditingController();
  final year = TextEditingController();
  final credit = TextEditingController();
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
              controller: year,
              decoration: const InputDecoration(labelText: "Year"),
            ),
            TextField(
              controller: name,
              decoration: const InputDecoration(labelText: "Course Name"),
            ),
            TextField(
              controller: credit,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: "Credit"),
            ),
            const SizedBox(height: 10),

            DropdownButton<String>(
              value: grade,
              isExpanded: true,
              items: ["A", "B", "C", "D", "F"]
                  .map(
                    (e) => DropdownMenuItem(
                      value: e,
                      child: Text(e),
                    ),
                  )
                  .toList(),
              onChanged: (v) => setState(() => grade = v!),
            ),

            const SizedBox(height: 20),

            ElevatedButton(
              child: const Text("Add Course"),
              onPressed: () async {
                if (name.text.isEmpty ||
                    year.text.isEmpty ||
                    credit.text.isEmpty) {
                  return;
                }

                await DBHelper.addModule(
                  widget.username,
                  year.text,
                  name.text,
                  int.parse(credit.text),
                  grade,
                );

                // 🔥 THIS IS THE MAGIC
                Navigator.pop(context, true);
              },
            ),
          ],
        ),
      ),
    );
  }
}
