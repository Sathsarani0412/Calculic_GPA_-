import 'package:flutter/material.dart';

class GPACircle extends StatelessWidget {
  final double gpa;

  const GPACircle({super.key, required this.gpa});

  @override
  Widget build(BuildContext context) {
    final percent = (gpa / 4.0).clamp(0.0, 1.0);

    return SizedBox(
      width: 240, // ⬅️ BIGGER
      height: 240, // ⬅️ BIGGER
      child: Stack(
        alignment: Alignment.center,
        children: [
          SizedBox(
            width: 220,
            height: 220,
            child: CircularProgressIndicator(
              value: percent,
              strokeWidth: 16, // ⬅️ thicker ring
              backgroundColor: Colors.white12,
              valueColor:
                  const AlwaysStoppedAnimation<Color>(Colors.pinkAccent),
            ),
          ),
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                gpa.toStringAsFixed(2),
                style: const TextStyle(
                  fontSize: 44, // ⬅️ larger text
                  fontWeight: FontWeight.bold,
                  color: Colors.pinkAccent,
                ),
              ),
              const SizedBox(height: 6),
              const Text(
                "Current GPA",
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.white70,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
