import 'package:flutter/material.dart';
import 'package:todo_app_flutter/screens/add_todo.dart';
import 'package:todo_app_flutter/widgets/todo_list.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('TODO App'),
        backgroundColor: Color(0xFFD9D9D9),
      ),
      body: TodoList(),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const AddTodoScreen()),
          );
        },
        backgroundColor: Color(0xFFC7C7C7),
        label: const Text('TODO Ekle'),
        extendedTextStyle: TextStyle(fontSize: 12),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        extendedPadding: const EdgeInsets.symmetric(
          horizontal: 44,
          vertical: 10,
        ),
      ),
    );
  }
}
