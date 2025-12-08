import 'package:tasky/data/models/task_model.dart';

class TaskEntry{
  Task task;
  DateTime date;
  bool isCompleted = false;

  TaskEntry(this.task, {this.isCompleted = false}) : date = DateTime.now();

  TaskEntry copyWith({
    Task? task,
    bool? isCompleted,
  }) {
    return TaskEntry(
      task ?? this.task,
      isCompleted: isCompleted ?? this.isCompleted,
    );
  }
}