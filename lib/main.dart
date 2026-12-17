import 'package:flutter/material.dart';
import 'search_screen.dart';
import 'users_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Модульний контроль',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const HomeScreen(),
    );
  }
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Практичні завдання')),
      body: ListView(
        children: [
          ListTile(
            title: const Text('Завдання 1: Історія пошуку'),
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const SearchScreen()),
            ),
          ),
          ListTile(
            title: const Text('Завдання 3: Користувачі (мережа + офлайн)'),
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const UsersScreen()),
            ),
          ),
          const ListTile(
            title: Text('Завдання 2: NotesRepository'),
            subtitle: Text('Див. lib/notes_repository.dart (логіка реалізована)'),
          ),
        ],
      ),
    );
  }
}
