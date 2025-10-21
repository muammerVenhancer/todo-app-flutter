import 'package:flutter/material.dart';
import 'package:todo_app_flutter/widgets/todo_form.dart';

class AddTodoScreen extends StatefulWidget {
  const AddTodoScreen({super.key});

  @override
  State<AddTodoScreen> createState() => _AddTodoScreenState();
}

class _AddTodoScreenState extends State<AddTodoScreen> {
  final titleController = TextEditingController();
  final descriptionController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('TODO App'),
        backgroundColor: Color(0xFFD9D9D9),
      ),
      body: Padding(padding: const EdgeInsets.all(16), child: TodoForm()),
    );
  }
}
