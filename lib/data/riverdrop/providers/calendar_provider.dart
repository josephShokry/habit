import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:tasky/data/models/task_entry_model.dart';
import 'package:tasky/data/models/task_model.dart';
import 'package:tasky/data/repositories/caldendar_repository.dart';
import 'package:tasky/data/riverdrop/providers/repositories_provider.dart';
import 'package:tasky/data/riverdrop/states/calendar_state.dart';

class CalendarNotifier extends StateNotifier<CalendarState> {
  final CalendarRepository _repository;

  CalendarNotifier(this._repository) : super(CalendarState.initial()) {
    _loadFromStorage();
  }
  
  void _loadFromStorage() {
    final allTasks = _repository.getAllTaskEntries();
    if (allTasks.isNotEmpty) {
      state = state.copyWith(tasksCalendar: allTasks);
    }
  }

  Future<void> _saveToStorage(DateTime date) async {
    final tasks = state.getTasksForDate(date);
    await _repository.saveTaskEntriesForDate(date, tasks);
  }

  List<TaskEntry> getTodaysTasks() {
    return state.getTodaysTasks();
  }

  void addTask(Task task) async {
    final date = DateTime.now();
    final normalizedDate = DateTime(date.year, date.month, date.day);
    
    final updatedMap = {
      ...state.tasksCalendar,
      normalizedDate: [
        ...state.getTodaysTasks(),
        TaskEntry(task),
      ],
    };
    
    state = state.copyWith(tasksCalendar: updatedMap);

    await _saveToStorage(normalizedDate);
  }

  void toggleTask(int taskIndex) async {
    final date = DateTime.now();
    final normalizedDate = DateTime(date.year, date.month, date.day);
    
    final currentTasks = state.getTodaysTasks();    
    final updatedTasks = List<TaskEntry>.from(currentTasks);
    updatedTasks[taskIndex] = updatedTasks[taskIndex].copyWith(
      isCompleted: !updatedTasks[taskIndex].isCompleted,
    );

    final updatedMap = {
      ...state.tasksCalendar,
      normalizedDate: updatedTasks,
    };
    
    state = state.copyWith(tasksCalendar: updatedMap);

    await _saveToStorage(normalizedDate);
  }
}

final calendarProvider = StateNotifierProvider<CalendarNotifier, CalendarState>((ref) {
  final repository = ref.watch(calendarRepositoryProvider);
  return CalendarNotifier(repository);
});

final todaysTasksProvider = Provider<List<TaskEntry>>((ref) {
  final calendarState = ref.watch(calendarProvider);
  return calendarState.getTodaysTasks();
});