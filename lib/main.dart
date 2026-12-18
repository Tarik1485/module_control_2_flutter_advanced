import 'package:flutter/material.dart';

import 'features/search/search_history_screen.dart';
import 'features/search/search_history_service.dart';
import 'features/notes/notes_screen.dart';
import 'features/users/users_screen.dart';
import 'features/cart_screen.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const AdvancedApp());
}

class AdvancedApp extends StatelessWidget {
  const AdvancedApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Advanced',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.indigo,
        ),
        useMaterial3: true,
      ),
      home: const HomeScreen(),
    );
  }
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final items = [
      (
        title: 'Кошик',
        subtitle: 'Додавання, кількість і видалення товарів',
        icon: Icons.shopping_cart_outlined,
        page: const CartScreen(),
      ),
      (
        title: 'Історія пошуку',
        subtitle: 'SharedPreferences',
        icon: Icons.history,
        page: SearchHistoryScreen(
          service: SearchHistoryService(),
        ),
      ),
      (
        title: 'Нотатки',
        subtitle: 'Локальне збереження даних',
        icon: Icons.note_alt_outlined,
        page: const NotesScreen(),
      ),
      (
        title: 'Користувачі',
        subtitle: 'HTTP, API та офлайн-кеш',
        icon: Icons.people_outline,
        page: const UsersScreen(),
      ),
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Flutter Advanced'),
        centerTitle: true,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text(
            'Практичні завдання',
            style: TextStyle(
              fontSize: 23,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            'Модульний контроль №2',
            style: TextStyle(color: Colors.grey),
          ),
          const SizedBox(height: 20),
          for (final item in items)
            Card(
              margin: const EdgeInsets.only(bottom: 12),
              child: ListTile(
                contentPadding: const EdgeInsets.all(16),
                leading: CircleAvatar(
                  child: Icon(item.icon),
                ),
                title: Text(
                  item.title,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                subtitle: Text(item.subtitle),
                trailing: const Icon(Icons.arrow_forward_ios),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => item.page,
                    ),
                  );
                },
              ),
            ),
          const SizedBox(height: 20),
          const Center(
            child: Text(
              'Flutter Advanced • Module 2',
              style: TextStyle(color: Colors.grey),
            ),
          ),
        ],
      ),
    );
  }
}
