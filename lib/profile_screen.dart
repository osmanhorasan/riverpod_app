import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:riverpod_app/login_screen.dart';
import 'package:riverpod_app/providers/provider_deneme.dart';

class ProfileScreen extends ConsumerWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final user = ref.watch(credentialProvider);

    return Scaffold(
      appBar: AppBar(title: const Text("Profil")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text("Hoşgeldin, ${user.username ?? ''}"),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                final box = Hive.box('auth');
                box.clear();

                ref.read(credentialProvider.notifier).state = User();

                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (context) => LoginScreen()),
                );
              },
              child: const Text("Çıkış Yap"),
            )
          ],
        ),
      ),
    );
  }
}
