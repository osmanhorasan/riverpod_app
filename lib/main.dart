import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:riverpod_app/list_screen3.dart';
import 'package:riverpod_app/login_screen.dart';
import 'package:riverpod_app/profile_screen.dart';
import 'package:riverpod_app/providers/provider_deneme.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Hive.initFlutter();
  await Hive.openBox('auth');

  runApp(const ProviderScope(child: MyApp()));
}

class MyApp extends ConsumerWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final box = Hive.box('auth');

    // Kaydedilen değerleri al
    final username = box.get('username') as String?;
    final passwordHash = box.get('passwordHash') as String?;

    if (username != null &&
        passwordHash != null &&
        username.isNotEmpty &&
        passwordHash.isNotEmpty) {
      // Provider’a set et
      ref.read(credentialProvider.notifier).state = User(
        username: username,
        passwordHash: passwordHash,
      );
      return MaterialApp(title: 'Navigation Example', home: ProfileScreen());
    } else {
      return MaterialApp(title: 'Navigation Example', home: HomePage());
    }
  }
}

class HomePage extends ConsumerWidget {
  HomePage({super.key});

  final TextEditingController usernameController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(title: const Text("Ana Sayfa")),
      body: Center(
        child: Column(
          children: [
            TextField(controller: usernameController, decoration: InputDecoration(labelText: "Kullanıcı Adı")),
            const SizedBox(height: 20),
            TextField(controller: passwordController, obscureText: true, decoration: InputDecoration(labelText: "Şifre")),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                final usersList = ref.read(users);

                ref.read(users.notifier).state = [
                  ...usersList,
                  User(
                    username: usernameController.text,
                    passwordHash: passwordController.text,
                  ),
                ];

                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const ListScreen3()),
                );
              },
              child: const Text("Kullanıcı Ekle"),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => LoginScreen()),
                );
              },
              child: const Text("Login"),
            ),
          ],
        ),
      ),
    );
  }
}
