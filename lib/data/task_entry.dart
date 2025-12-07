import 'package:tasky/data/task.dart';

class TaskEntry{
  Task task;
  DateTime date;
  bool isCompleted = false;

  TaskEntry(this.task) : date = DateTime.now();

}