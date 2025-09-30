import 'package:flutter/material.dart';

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
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: SizedBox(
          child: Column(
            children: [
              TextField(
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
                onChanged: (value) => {titleController.text = value},
              ),
              const SizedBox(height: 20),
              TextField(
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
                onChanged: (value) => {descriptionController.text = value},
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: () {
                  print(
                    'title: ${titleController.text}, description: ${descriptionController.text}',
                  );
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
          ),
        ),
      ),
    );
  }
}
