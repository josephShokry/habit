import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:tasky/data/models/day_progress.dart';
import 'package:tasky/data/models/task_model.dart';
import 'package:tasky/data/repositories/tasks_repository.dart';
import 'package:tasky/data/riverdrop/providers/calendar_provider.dart';
import 'package:tasky/data/riverdrop/providers/repositories_provider.dart';

class TasksNotifier extends StateNotifier<List<Task>> {
  final TasksRepository _repository;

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

  void toggleTaskCompletionState(int key, DateTime date) {
    final task = getTaskByKey(key);
    if (task.isCompletedForDate(date)) {
      task.uncompleteTaskForDate(date);
    } else {
      task.completeTaskForDate(date);
    }
    updateTask(key, task);
  }

  void updateTask(int key, Task task) {
    _repository.updateTask(key, task);
    //TODO: do we actually need to reload all tasks here?
    _loadTasks();
  }
}

final tasksProvider = StateNotifierProvider<TasksNotifier, List<Task>>((ref) {
  final repository = ref.watch(tasksRepositoryProvider);
  return TasksNotifier(repository);
});

final dayProgressProvider = Provider<DayProgress>((ref) {
  final tasks = ref.watch(tasksProvider);
  final calendarDate = ref.watch(calendarProvider);
  return DayProgress.fromTasks(tasks, calendarDate);
});