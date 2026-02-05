import 'package:flutter/material.dart';
import '../database/db_helper.dart';
import '../widgets/gpa_circle.dart';
import 'login.dart';
import 'modules.dart'; // ✅ IMPORTANT

class HomeScreen extends StatefulWidget {
  final String username;
  const HomeScreen({super.key, required this.username});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<Map<String, dynamic>> modules = [];
  double gpa = 0.0;

  // Grade → GPA mapping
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

  // Load modules & calculate GPA
  Future<void> loadModules() async {
    final data = await DBHelper.getModules(widget.username);

    double totalPoints = 0;
    double totalCredits = 0;

    for (var m in data) {
      totalPoints += gradePoint(m['grade']) * m['credit'];
      totalCredits += m['credit'];
    }

    setState(() {
      modules = data;
      gpa = totalCredits == 0 ? 0.0 : totalPoints / totalCredits;
    });
  }

  // 🔥 Open Modules & refresh GPA when returning
  Future<void> openModules() async {
    final changed = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => ModulesScreen(username: widget.username),
      ),
    );

    if (changed == true) {
      loadModules(); // 🔥 auto refresh GPA
    }
  }

  @override
  void initState() {
    super.initState();
    loadModules();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Welcome ${widget.username}"),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (_) => LoginScreen()),
              );
            },
          ),
        ],
      ),

      // ✅ ADD MODULE BUTTON
      floatingActionButton: FloatingActionButton(
        onPressed: openModules,
        child: const Icon(Icons.add),
      ),

      body: Column(
        children: [
          const SizedBox(height: 20),
          GPACircle(gpa: gpa),
          const SizedBox(height: 10),

          Expanded(
            child: modules.isEmpty
                ? const Center(
                    child: Text(
                      "No modules added yet",
                      style: TextStyle(fontSize: 16),
                    ),
                  )
                : ListView.builder(
                    itemCount: modules.length,
                    itemBuilder: (_, i) {
                      final m = modules[i];
                      return Card(
                        margin: const EdgeInsets.symmetric(
                            horizontal: 16, vertical: 6),
                        child: ListTile(
                          title: Text(m['name']),
                          subtitle: Text(
                            "Credits: ${m['credit']} | Grade: ${m['grade']}",
                          ),
                          trailing: IconButton(
                            icon: const Icon(Icons.delete, color: Colors.red),
                            onPressed: () async {
                              await DBHelper.deleteModule(m['id']);
                              loadModules(); // 🔥 recalc GPA
                            },
                          ),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
