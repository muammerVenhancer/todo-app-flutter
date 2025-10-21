class TodoModel {
  final String id;
  final String title;
  final String description;
  final DateTime createdAt;
  final bool isCompleted;

  TodoModel({
    required this.id,
    required this.title,
    required this.description,
    required this.createdAt,
    this.isCompleted = false,
  });
}
