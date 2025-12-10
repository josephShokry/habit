import 'package:hive_flutter/hive_flutter.dart';
import 'package:tasky/data/models/task_model.dart';

class TasksRepository {
  static const String _boxName = 'tasks_box';
  
  Box<Task> get _box => Hive.box<Task>(_boxName);

  Future<void> saveTask(Task task) async {
    _box.add(task);
  }

  Future<List<Task>> getTasks() async {
    return _box.values.toList();
  }
}