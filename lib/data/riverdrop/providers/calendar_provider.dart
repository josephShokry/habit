import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:tasky/core/logger.dart';
import 'package:tasky/data/models/task_entry_model.dart';
import 'package:tasky/data/models/task_model.dart';
import 'package:tasky/data/repositories/caldendar_repository.dart';
import 'package:tasky/data/repositories/tasks_repository.dart';
import 'package:tasky/data/riverdrop/states/calendar_state.dart';

class CalendarNotifier extends StateNotifier<CalendarState> {
  final CalendarRepository _calendarRepository = CalendarRepository();
  final TasksRepository _tasksRepository = TasksRepository();

  CalendarNotifier() : super(CalendarState(tasksCalendar: {})) {
    _initialize();
  }

  Future<void> _initialize() async {
    await _initializeTodayIfNeeded();
    _loadFromStorage();
  }
  
  Future<void> _initializeTodayIfNeeded() async {
    final today = DateTime.now();
    await _initializeDayIfNeeded(today);
  }

  Future<void> _initializeDayIfNeeded(DateTime date) async {
    final normalized = DateTime(date.year, date.month, date.day);
    
    if (_calendarRepository.isDayInitialized(normalized)) return;

    final taskTemplates = _tasksRepository.getAllTasks();

    await _calendarRepository.initializeToday(taskTemplates);
  }

  void _loadFromStorage() {
    final allTasks = _calendarRepository.getAllTaskEntries();
    logger.d("📥 Loading from storage: ${allTasks.length} dates");
    
    if (allTasks.isNotEmpty) {
      state = state.copyWith(tasksCalendar: allTasks);
    }
  }

  Future<void> _saveToStorage(DateTime date) async {
    final tasks = state.getTasksForDate(date);
    await _calendarRepository.saveTaskEntriesForDate(date, tasks);
    logger.d("💾 Saved ${tasks.length} tasks for ${_formatDate(date)}");
  }

  List<TaskEntry> getTodaysTasks() {
    return state.getTodaysTasks();
  }

  Future<void> addTask(Task task) async {
    final date = DateTime.now();
    final normalizedDate = DateTime(date.year, date.month, date.day);
    
    final updatedMap = {
      ...state.tasksCalendar,
      normalizedDate: [
        ...state.getTodaysTasks(),
        TaskEntry(task.key, task.title),
      ],
    };
    
    state = state.copyWith(tasksCalendar: updatedMap);
    await _saveToStorage(normalizedDate);
    
    logger.d("✓ Task added: ${task.title}");
  }

  Future<void> toggleTask(int taskIndex) async {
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
    
    logger.d("✓ Task toggled at index $taskIndex");
  }

  Future<void> deleteTaskEntryByTaskKey(dynamic taskKey) async {
    logger.d("🗑️ Attempting to delete task with key: $taskKey");
    
    final date = DateTime.now();
    final normalizedDate = DateTime(date.year, date.month, date.day);
    
    final currentTasks = state.getTodaysTasks();
    logger.d("  Current tasks count: ${currentTasks.length}");
    
    // Filter out the task with matching key
    final updatedTasks = currentTasks.where((taskEntry) {
      final matches = taskEntry.taskKey == taskKey;
      if (matches) {
        logger.d("  Found matching task: ${taskEntry.taskTitle}");
      }
      return !matches; // Keep tasks that DON'T match
    }).toList();
    
    logger.d("  Updated tasks count: ${updatedTasks.length}");
    
    // Check if anything was actually removed
    if (updatedTasks.length == currentTasks.length) {
      logger.d("⚠️ No task was removed - key not found!");
      return;
    }
    
    // Create a completely new map to ensure state change
    final updatedMap = Map<DateTime, List<TaskEntry>>.from(state.tasksCalendar);
    updatedMap[normalizedDate] = updatedTasks;
    
    // Force state update
    state = CalendarState(tasksCalendar: updatedMap);
    
    await _saveToStorage(normalizedDate);
    
    logger.d("✓ Task deleted, remaining: ${updatedTasks.length}");
  }

  String _formatDate(DateTime date) {
    return '${date.year}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}';
  }

  void updateTaskEntry(int key, Task task) {
    final date = DateTime.now();
    final normalizedDate = DateTime(date.year, date.month, date.day);
    
    final currentTasks = state.getTodaysTasks();
    final updatedTasks = currentTasks.map((entry) {
      if (entry.taskKey == key) {
        return TaskEntry(entry.taskKey, task.title, isCompleted: entry.isCompleted);
      }
      return entry;
    }).toList();

    final updatedMap = {
      ...state.tasksCalendar,
      normalizedDate: updatedTasks,
    };
    
    state = state.copyWith(tasksCalendar: updatedMap);
    _saveToStorage(normalizedDate);
    
    logger.d("✓ Task entry updated for key: $key");
  }
}

final calendarProvider = StateNotifierProvider<CalendarNotifier, CalendarState>((ref) {
  return CalendarNotifier();
});

final todaysTasksProvider = Provider<List<TaskEntry>>((ref) {
  final calendarState = ref.watch(calendarProvider);
  return calendarState.getTodaysTasks();
});