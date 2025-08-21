import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:riverpod_app/profile_screen.dart';
import 'package:riverpod_app/providers/provider_deneme.dart';

class LoginScreen extends ConsumerWidget {
  LoginScreen({super.key});

  final TextEditingController usernameController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(title: const Text("Login")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: usernameController,
              decoration: InputDecoration(labelText: "Kullanıcı Adı"),
            ),
            const SizedBox(height: 20),
            TextField(
              controller: passwordController,
              obscureText: true,
              decoration: InputDecoration(labelText: "Şifre"),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                final username = usernameController.text;
                final password = passwordController.text;

                final usersList = ref.read(users);

                // listede User nesnesi var, o yüzden kontrol böyle yapılmalı:
                final exists = usersList.any(
                  (u) => u.username == username && u.passwordHash == password,
                );

                if (exists) {
                  // Hive'a kaydet
                  final box = Hive.box('auth');
                  box.put('username', username);
                  box.put('passwordHash', password);

                  // Provider’a set et
                  ref.read(credentialProvider.notifier).state = User(
                    username: username,
                    passwordHash: password,
                  );

                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(builder: (context) => ProfileScreen()),
                  );
                } else {
                  debugPrint("Kullanıcı Yok");
                }
              },
              child: const Text("Giriş Yap"),
            ),
          ],
        ),
      ),
    );
  }
}
