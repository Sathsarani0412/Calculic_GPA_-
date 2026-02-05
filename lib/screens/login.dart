import 'package:flutter/material.dart';
import '../database/db_helper.dart';
import '../widgets/glass_textfield.dart';
import 'signup.dart';
import 'forgot_password.dart';
import 'main_navigation.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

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
              "Login",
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
                final ok = await DBHelper.login(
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
                    const SnackBar(content: Text("Invalid login")),
                  );
                }
              },
              child: const Text("Login"),
            ),
            TextButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const SignupScreen(),
                  ),
                );
              },
              child: const Text("Create Account"),
            ),
            TextButton(
  onPressed: () {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => ForgotPasswordScreen(),
      ),
    );
  },
  child: const Text("Forgot Password"),
),

          ],
        ),
      ),
    );
  }
}
