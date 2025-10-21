import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:todo_app_flutter/model/todo.dart';
import 'package:todo_app_flutter/provider/todo_provider.dart';

class TodoForm extends StatefulWidget {
  const TodoForm({super.key});

  @override
  State<TodoForm> createState() => _TodoFormState();
}

void _addTodo(
  BuildContext context,
  TextEditingController titleController,
  TextEditingController descriptionController,
) {
  final title = titleController.text;
  final description = descriptionController.text;

  if (title.isNotEmpty && description.isNotEmpty) {
    final todoProvider = Provider.of<TodoProvider>(context, listen: false);

    todoProvider.addTodo(
      TodoModel(
        id: DateTime.now().toString(),
        title: title,
        description: description,
        createdAt: DateTime.now(),
      ),
    );

    titleController.clear();
    descriptionController.clear();

    Navigator.pop(context);
  }
}

class _TodoFormState extends State<TodoForm> {
  final titleController = TextEditingController();
  final descriptionController = TextEditingController();

  @override
  void dispose() {
    titleController.dispose();
    descriptionController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        TextField(
          controller: titleController,
          decoration: const InputDecoration(
            labelText: 'Başlık',
            labelStyle: TextStyle(color: Colors.black),
            hintText: 'Başlık girin',
            hintStyle: TextStyle(color: Colors.black26),
            border: OutlineInputBorder(borderSide: BorderSide.none),
            filled: true,
            fillColor: Colors.black26,
          ),
          style: const TextStyle(color: Colors.black),
        ),
        const SizedBox(height: 20),
        TextField(
          controller: descriptionController,
          decoration: const InputDecoration(
            labelText: 'Açıklama',
            labelStyle: TextStyle(color: Colors.black),
            hintText: 'Açıklama girin',
            hintStyle: TextStyle(color: Colors.black26),
            border: OutlineInputBorder(borderSide: BorderSide.none),
            filled: true,
            fillColor: Colors.black26,
          ),
          style: const TextStyle(color: Colors.black),
        ),
        const SizedBox(height: 20),
        ElevatedButton(
          onPressed: () {
            _addTodo(context, titleController, descriptionController);
          },
          style: ElevatedButton.styleFrom(
            minimumSize: const Size.fromHeight(50),
            backgroundColor: Colors.black26,
            foregroundColor: Colors.white,
            textStyle: const TextStyle(color: Colors.white),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
          ),
          child: const Text('Ekle'),
        ),
      ],
    );
  }
}
