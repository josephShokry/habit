import 'package:tasky/data/models/task_model.dart';

class TaskEntry{
  Task task;
  bool isCompleted = false;

  TaskEntry(this.task) :
    isCompleted = false;
  
  TaskEntry copyWith({
    Task? task,
    bool? isCompleted,
  }) {
    final copy = TaskEntry(task ?? this.task);
    copy.isCompleted = isCompleted ?? this.isCompleted;
    
    return copy;
  }
}