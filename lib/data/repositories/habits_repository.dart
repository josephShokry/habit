import 'package:habit/core/utils/logger.dart';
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
    logger.i("Delete_habit: a habit was deleted");
  }

  Future<void> updateHabit(int key, Habit habit) async {
    await _box.put(key, habit);
  }

  int getHabitsCountByGroupId(String groupId) {
    return _box.values.where((habit) => habit.groupId == groupId).length;
  }

  Future<void> assignOrphanHabitsToGroup(String groupId) async {
    final orphanHabits = _box.values
        .where((habit) => habit.groupId == null)
        .toList();
    for (final habit in orphanHabits) {
      habit.groupId = groupId;
      await habit.save();
    }
  }
}
