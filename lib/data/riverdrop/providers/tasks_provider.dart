import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:tasky/data/models/task_model.dart';
import 'package:tasky/data/repositories/tasks_repository.dart';
import 'package:tasky/data/riverdrop/providers/calendar_provider.dart';
import 'package:tasky/data/riverdrop/providers/repositories_provider.dart';

class TasksNotifier extends StateNotifier<List<Task>> {
  final TasksRepository _repository;
  final Ref _ref;

  TasksNotifier(this._repository, this._ref) : super([]) {
    _loadTasks();
  }

  void _loadTasks() {
    state = _repository.getAllTasks();
  }
  
  Future<void> addTask(Task task) async {
    await _repository.addTask(task);
    _loadTasks();
    _ref.read(calendarProvider.notifier).addTask(task);
  }

  void deleteTaskByKey(int key) {
    _ref.read(calendarProvider.notifier).deleteTaskEntryByTaskKey(key);
    _repository.deleteByKey(key);
    _loadTasks();
  }

  Task getTaskByKey(int key) {
    return state.firstWhere((task) => task.key == key);
  }

  void updateTask(int key, Task task) {
    _repository.updateTask(key, task);
    _loadTasks();
    _ref.read(calendarProvider.notifier).updateTaskEntry(key, task);
  }
}

final tasksProvider = StateNotifierProvider<TasksNotifier, List<Task>>((ref) {
  final repository = ref.watch(tasksRepositoryProvider);
  return TasksNotifier(repository, ref);
});