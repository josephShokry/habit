import 'package:hive_flutter/hive_flutter.dart';
import 'package:habit/data/models/habit_model.dart';

class HabitsRepository {
  static const String _boxName = 'tasks_box';
  
  Box<Habit> get _box => Hive.box<Habit>(_boxName);

  Future<void> addHabit(Habit habit) async {
    await _box.add(habit);
  }

  List<Habit> getAllHabits() {
    return _box.values.toList();
  }

  Future<void> deleteByKey(int key) async {
    await _box.delete(key);
  }

  Future<void> updateHabit(int key, Habit habit) async {
    await _box.put(key, habit);
  }
}