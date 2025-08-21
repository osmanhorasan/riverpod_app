import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_app/providers/provider_deneme.dart';

class ListScreen3 extends ConsumerWidget {
  const ListScreen3({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final userList = ref.watch(users);

    return Scaffold(
      appBar: AppBar(title: const Text("Kullanıcı Listesi")),
      body: ListView.builder(
        itemCount: userList.length,
        itemBuilder: (context, index) {
          final user = userList[index];
          return ListTile(
            title: Text(user.username!),
            subtitle: Text(user.passwordHash!),
            trailing: IconButton(
              icon: const Icon(Icons.delete),
              onPressed: () {
                final newList = [...userList]..removeAt(index);
                ref.read(users.notifier).state = newList;
              },
            ),
          );
        },
      ),
    );
  }
}
