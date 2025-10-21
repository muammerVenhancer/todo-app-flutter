import 'package:flutter/material.dart';

class TodoListItem extends StatelessWidget {
  final String title;
  final String description;
  final DateTime createdAt;
  final VoidCallback onDelete;

  const TodoListItem({
    super.key,
    required this.title,
    required this.description,
    required this.createdAt,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onDelete,
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              color: Colors.grey,
              spreadRadius: 0,
              blurRadius: 4,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Text(title, style: const TextStyle(fontSize: 16)),
                  ),
                  Text(
                    '${createdAt.day}.${createdAt.month}.${createdAt.year}',
                    style: const TextStyle(fontSize: 12),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              Text(description, style: const TextStyle(fontSize: 12)),
            ],
          ),
        ),
      ),
    );
  }
}
