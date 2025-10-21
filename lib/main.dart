import 'package:flutter/material.dart';
import 'models/user.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final user1 = User(id: '1', name: 'Kifayat', email: 'kifayat@gmail.com');
    final guest = User.guest();
    final fromJson = User.fromJson({
      'id': '2',
      'name': 'Mahdi',
      'email': 'mahdi@gmail.com',
    });
    const constUser = User.constant();

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(title: const Text('Dart Constructors')),
        body: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Normal User: ${user1.name}, ${user1.email}'),
              Text('Guest User: ${guest.name}, ${guest.email}'),
              Text('From JSON: ${fromJson.name}, ${fromJson.email}'),
              Text('Const User: ${constUser.name}, ${constUser.email}'),
            ],
          ),
        ),
      ),
    );
  }
}
