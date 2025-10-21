import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:todo_app_flutter/provider/todo_provider.dart';
import 'package:todo_app_flutter/widgets/todo_list_item.dart';

class TodoList extends StatefulWidget {
  const TodoList({super.key});

  @override
  State<TodoList> createState() => _TodoListState();
}

void _deleteTodoAt(BuildContext context, String id) {
  final todoProvider = Provider.of<TodoProvider>(context, listen: false);

  todoProvider.removeTodo(id);
}

class _TodoListState extends State<TodoList> {
  @override
  Widget build(BuildContext context) {
    return Consumer<TodoProvider>(
      builder: (context, todoProvider, child) {
        if (todoProvider.todos.isEmpty) {
          return const Center(
            child: Text(
              'Henüz todo eklenmemiş',
              style: TextStyle(fontSize: 16, color: Colors.grey),
            ),
          );
        }

        return ListView.separated(
          itemBuilder: (context, index) {
            final todo = todoProvider.todos[index];
            return TodoListItem(
              title: todo.title,
              description: todo.description,
              createdAt: todo.createdAt,
              onDelete: () {
                _deleteTodoAt(context, todo.id);
              },
            );
          },
          itemCount: todoProvider.todos.length,
          separatorBuilder: (context, index) => SizedBox(height: 10),
          padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 25),
        );
      },
    );
  }
}
