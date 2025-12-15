import 'package:hive_flutter/hive_flutter.dart';
import 'package:tasky/data/models/task_model.dart';

class TasksRepository {
  static const String _boxName = 'tasks_box';
  
  Box<Task> get _box => Hive.box<Task>(_boxName);

  Future<void> addTask(Task task) async {
    await _box.add(task);
  }

  List<Task> getAllTasks() {
    return _box.values.toList();
  }

  Future<void> deleteByKey(int key) async {
    await _box.delete(key);
  }

  Future<void> updateTask(int key, Task task) async {
    await _box.put(key, task);
  }
}