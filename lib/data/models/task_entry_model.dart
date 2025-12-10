import 'package:hive/hive.dart';
import 'package:tasky/data/models/task_model.dart';

part 'task_entry_model.g.dart';

@HiveType(typeId: 1)
class TaskEntry extends HiveObject {
  @HiveField(0)
  Task task;

  @HiveField(1)
  bool isCompleted;

  TaskEntry(this.task, {this.isCompleted = false});

  TaskEntry copyWith({
    Task? task,
    bool? isCompleted,
  }) {
    return TaskEntry(
      task ?? this.task,
      isCompleted: isCompleted ?? this.isCompleted,
    );
  }

  @override
  String toString() {
    return 'TaskEntry{task: ${task.toString()}, isCompleted: $isCompleted}';
  }
}