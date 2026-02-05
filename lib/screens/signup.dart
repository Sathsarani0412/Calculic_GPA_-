import 'package:flutter/material.dart';
import '../database/db_helper.dart';
import '../widgets/glass_textfield.dart';
import 'main_navigation.dart';

class SignupScreen extends StatelessWidget {
  const SignupScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final userCtrl = TextEditingController();
    final passCtrl = TextEditingController();

    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              "Sign Up",
              style: TextStyle(fontSize: 28, color: Colors.pinkAccent),
            ),
            const SizedBox(height: 30),
            GlassTextField(hint: "Username", controller: userCtrl),
            const SizedBox(height: 15),
            GlassTextField(
              hint: "Password",
              controller: passCtrl,
              obscure: true,
            ),
            const SizedBox(height: 25),
            ElevatedButton(
              onPressed: () async {
                final bool ok = await DBHelper.signup(
                  userCtrl.text.trim(),
                  passCtrl.text.trim(),
                );

                if (ok) {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(
                      builder: (_) => MainNavigation(
                        username: userCtrl.text.trim(),
                      ),
                    ),
                  );
                } else {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text("User already exists"),
                    ),
                  );
                }
              },
              child: const Text("Create Account"),
            ),
          ],
        ),
      ),
    );
  }
}
