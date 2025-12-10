import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:tasky/data/models/task_entry_model.dart';
import 'package:tasky/data/models/task_model.dart';
import 'package:tasky/data/repositories/caldendar_repository.dart';
import 'package:tasky/data/repositories/tasks_repository.dart';
import 'package:tasky/data/riverdrop/providers/repositories_provider.dart';
import 'package:tasky/data/riverdrop/states/calendar_state.dart';

class CalendarNotifier extends StateNotifier<CalendarState> {
  final CalendarRepository _calendarRepository = CalendarRepository();
  final TasksRepository _tasksRepository = TasksRepository();

  CalendarNotifier() : super(CalendarState.initial()) {
    _initialize();
  }

  Future<void> _initialize() async {
    _initializeTodayIfNeeded();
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
    if (taskTemplates.isEmpty) return;

    await _calendarRepository.initializeToday(taskTemplates);
  }

  void _loadFromStorage() {
    final allTasks = _calendarRepository.getAllTaskEntries();
    if (allTasks.isNotEmpty) {
      state = state.copyWith(tasksCalendar: allTasks);
    }
  }

  Future<void> _saveToStorage(DateTime date) async {
    final tasks = state.getTasksForDate(date);
    await _calendarRepository.saveTaskEntriesForDate(date, tasks);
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
  ref.watch(calendarRepositoryProvider);
  return CalendarNotifier();
});

final todaysTasksProvider = Provider<List<TaskEntry>>((ref) {
  final calendarState = ref.watch(calendarProvider);
  return calendarState.getTodaysTasks();
});