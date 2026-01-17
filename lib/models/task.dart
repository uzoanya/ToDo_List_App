// task.dart
import 'package:hive/hive.dart';

import 'package:todo_app/screens/task_page.dart';

@HiveType(typeId: 0)
class Task extends HiveObject {
  @HiveField(0)
  String title;

  @HiveField(1)
  bool completed;

  @HiveField(2)
  DateTime createdAt;

  Task({
    required this.title,
    this.completed = false,
    DateTime? createdAt,
  }) : createdAt = createdAt ?? DateTime.now();
}
