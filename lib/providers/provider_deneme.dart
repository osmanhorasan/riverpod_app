import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive_flutter/hive_flutter.dart';







/* ################################################################################ */

class User {
  String? username;
  String? passwordHash;
  User({this.username, this.passwordHash});
}

final users = StateProvider<List<User>>((ref) => []);

final authBoxProvider = Provider<Box>((ref) => Hive.box('auth'));

final credentialProvider = StateProvider<User>((ref) {
  final box = ref.read(authBoxProvider);
  final u = box.get('username') as String?;
  final p = box.get('passwordHash') as String?;
  return User(username: u, passwordHash: p);
});

/* ################################################################################ */