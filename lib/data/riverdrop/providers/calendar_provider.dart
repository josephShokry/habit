import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:tasky/data/models/task_entry_model.dart';
import 'package:tasky/data/models/task_model.dart';
import 'package:tasky/data/riverdrop/states/calendar_state.dart';

class CalendarNotifier extends StateNotifier<CalendarState> {
  CalendarNotifier() : super(CalendarState.initial());
  
  List<TaskEntry> getTodaysTasks() {
    return state.getTodaysTasks();
  }

  void addTask(Task task) {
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
  }

  void toggleTask(int taskIndex) {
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
  }
}

final calendarProvider = StateNotifierProvider<CalendarNotifier, CalendarState>((ref) {
  return CalendarNotifier();
});

final todaysTasksProvider = Provider<List<TaskEntry>>((ref) {
  ref.watch(calendarProvider);
  return ref.read(calendarProvider.notifier).getTodaysTasks();
});