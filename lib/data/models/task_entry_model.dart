import 'package:hive/hive.dart';
import 'package:tasky/data/models/task_model.dart';

part 'task_entry_model.g.dart';

@HiveType(typeId: 1)
class TaskEntry extends HiveObject {
  @HiveField(0)
  int taskKey;

  @HiveField(1)
  String taskTitle;

  @HiveField(2)
  bool isCompleted;

  TaskEntry(this.taskKey, this.taskTitle, {this.isCompleted = false});

  TaskEntry copyWith({
    Task? task,
    bool? isCompleted,
  }) {
    return TaskEntry(
      taskKey,
      taskTitle,
      isCompleted: isCompleted ?? this.isCompleted,
    );
  }

  @override
  String toString() {
    return 'TaskEntry{task: $taskTitle, isCompleted: $isCompleted}';
  }
}