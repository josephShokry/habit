import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:tasky/core/logger.dart';
import 'package:tasky/data/models/day_progress.dart';
import 'package:tasky/data/models/task_model.dart';
import 'package:tasky/data/repositories/tasks_repository.dart';
import 'package:tasky/data/riverdrop/providers/calendar_provider.dart';
import 'package:tasky/data/riverdrop/providers/repositories_provider.dart';
import 'package:tasky/utils/date_utils.dart';

class TasksNotifier extends StateNotifier<List<Task>> {
  // Configuration: Grace period hour (tasks from yesterday are editable until this hour)
  static const int gracePeriodHour = 6; // 6 AM
  final TasksRepository _repository;

  final _completionController = StreamController<bool>.broadcast();
  Stream<bool> get completionEvents => _completionController.stream;

  TasksNotifier(this._repository) : super([]) {
    _loadTasks();
  }

  void _loadTasks() {
    state = _repository.getAllTasks();
  }
  
  Future<void> addTask(Task task) async {
    await _repository.addTask(task);
    _loadTasks();
  }

  void deleteTaskByKey(int key) {
    _repository.deleteByKey(key);
    _loadTasks();
  }

  Task getTaskByKey(int key) {
    return state.firstWhere((task) => task.key == key);
  }

  bool toggleTaskCompletionState(int key, DateTime date) {
    if(!isActiveForDate(date)) return false;

    final task = getTaskByKey(key);
    bool state;
    if (task.isCompletedForDate(date)) {
      task.uncompleteTaskForDate(date);
      state = false;
    } else {
      task.completeTaskForDate(date);
      state = true;
    }
    
    updateTask(key, task);
    _completionController.add(state);
    return true;
  }

  void updateTask(int key, Task task) {
    _repository.updateTask(key, task);
    //TODO: do we actually need to reload all tasks here?
    _loadTasks();
  }

  bool isActiveForDate(DateTime date) {
    Duration dif = date.difference(DateTime.now());
    Duration threshold = Duration(hours: -1 * (gracePeriodHour), days: -1);
    if(dif > threshold && dif < Duration(hours: 0)) {
      return true;
    }

    return false;
  }

  int countNumberOfMissedHabits(DateTime startDate, int numberOfPreviousDays){
    int total = 0;
    DateTime checkingDay = startDate;
    for(int i = 1;i<=numberOfPreviousDays;i++){
      checkingDay = checkingDay.subtract(Duration(days: 1));
      total += _countNumberOfMissedHabitsForDay(checkingDay);
    }
    return total;
  }
  int _countNumberOfMissedHabitsForDay(DateTime day) {
    int count = 0;

    for (final task in state) {
      bool old = !task.createdAt.isAfter(day);
      bool notComp = !task.isCompletedForDate(day);
      if (old && notComp) {
        count++;
      }
    }
    logger.i("number of missed habits for day: $day is: $count");
    return count;
  }
}

final tasksProvider = StateNotifierProvider<TasksNotifier, List<Task>>((ref) {
  final repository = ref.watch(tasksRepositoryProvider);
  return TasksNotifier(repository);
});

final selectedDateTasksProvider = Provider<List<Task>>((ref) {
  final allTasks = ref.watch(tasksProvider);
  final selectedDate = ref.watch(calendarProvider);
  final selectedDateTasks = allTasks.where((task) => task.createdAt.isBeforeOrSame(selectedDate)).toList();
  return selectedDateTasks;
});

final dayProgressProvider = Provider<DayProgress>((ref) {
  final selectedDateTasks = ref.watch(selectedDateTasksProvider);
  final selectedDate = ref.read(calendarProvider);
  return DayProgress.fromTasks(selectedDateTasks, selectedDate);
});