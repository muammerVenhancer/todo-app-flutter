import 'package:flutter/material.dart';
import 'package:todo_app_flutter/screens/add_todo.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final List<Map<String, dynamic>> todoItems = [
    {
      'title': 'Kahvaltı yap',
      'description': 'Lezzetli bir kahvaltı yap',
      'createdAt': DateTime.now(),
    },
    {
      'title': 'Ders çalış',
      'description': 'Flutter ile ilgili ders çalış',
      'createdAt': DateTime.now(),
    },
    {
      'title': 'Alışveriş yap',
      'description': 'Marketten gerekli malzemeleri al',
      'createdAt': DateTime.now(),
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('TODO App'),
        backgroundColor: Color(0xFFD9D9D9),
      ),
      body: ListView(
        children: [
          for (var item in todoItems)
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
              decoration: BoxDecoration(
                color: Colors.white,
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey,
                    spreadRadius: 2,
                    blurRadius: 5,
                    offset: const Offset(0, 3),
                  ),
                ],
              ),
              child: ListTile(
                title: Text(item['title']),
                subtitle: Text(item['description']),
                trailing: Text(
                  '${item['createdAt'].day}.${item['createdAt'].month}.${item['createdAt'].year}',
                ),
              ),
            ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const AddTodoScreen()),
          );
        },
        backgroundColor: Color(0xFFD9D9D9),
        label: const Text('TODO Ekle'),
      ),
    );
  }
}
