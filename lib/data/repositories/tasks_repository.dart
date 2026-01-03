import 'package:hive_flutter/hive_flutter.dart';
import 'package:habit/data/models/task_model.dart';

class TasksRepository {
  static const String _boxName = 'tasks_box';
  
  Box<Task> get _box => Hive.box<Task>(_boxName);

  Future<void> addHabit(Task habit) async {
    await _box.add(habit);
  }

  List<Task> getAllHabits() {
    return _box.values.toList();
  }

  Future<void> deleteByKey(int key) async {
    await _box.delete(key);
  }

  Future<void> updateHabit(int key, Task habit) async {
    await _box.put(key, habit);
  }
}