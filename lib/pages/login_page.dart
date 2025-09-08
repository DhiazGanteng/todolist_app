import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../routes/app_routes.dart';

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    final usernameController = TextEditingController();
    final passwordController = TextEditingController();

    return Scaffold(
      appBar: AppBar(title: const Text("Login Page")),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            TextField(
              controller: usernameController,
              decoration: const InputDecoration(labelText: "Username"),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: passwordController,
              obscureText: true,
              decoration: const InputDecoration(labelText: "Password"),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                // dummy login, langsung redirect ke dashboard
                if (usernameController.text.isNotEmpty &&
                    passwordController.text.isNotEmpty) {
                  Get.offNamed(AppRoutes.dashboard);
                } else {
                  Get.snackbar("Error", "Username dan Password wajib diisi");
                }
              },
              child: const Text("Login"),
            ),
          ],
        ),
      ),
    );
  }
}
