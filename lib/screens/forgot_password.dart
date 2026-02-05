import 'package:flutter/material.dart';
import '../widgets/glass_textfield.dart';

class ForgotPasswordScreen extends StatelessWidget {
  ForgotPasswordScreen({super.key});

  final userCtrl = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Forgot Password")),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            GlassTextField(
                hint: "Enter Username", controller: userCtrl),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text(
                        "Password reset feature is demo-only.\nPlease re-register."),
                  ),
                );
              },
              child: const Text("Reset Password"),
            )
          ],
        ),
      ),
    );
  }
}
