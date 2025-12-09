import 'package:tasky/data/models/task_entry_model.dart';
import 'package:tasky/data/models/task_model.dart';

class CalendarState {
  final Map<DateTime, List<TaskEntry>> tasksCalendar;

  CalendarState({
    required this.tasksCalendar,
  });

  factory CalendarState.initial() {
    final today = DateTime.now();
    final normalizedToday = DateTime(today.year, today.month, today.day);
    
    return CalendarState(
      tasksCalendar: {
        normalizedToday: [
          TaskEntry(Task('Morning workout')),
          TaskEntry(Task('Review pull requests')),
          TaskEntry(Task('Team meeting at 2pm')),
        ],
      },
    );
  }

  List<TaskEntry> getTasksForDate(DateTime date) {
    final normalizedDate = DateTime(date.year, date.month, date.day);
    return tasksCalendar[normalizedDate] ?? [];
  }

  List<TaskEntry> getTodaysTasks() {
    return getTasksForDate(DateTime.now());
  }

  CalendarState copyWith({
    Map<DateTime, List<TaskEntry>>? tasksCalendar,
  }) {
    return CalendarState(
      tasksCalendar: tasksCalendar ?? this.tasksCalendar,
    );
  }

  int get completedCount => getTodaysTasks().where((t) => t.isCompleted).length;
  int get totalCount => getTodaysTasks().length;
  double get progress => totalCount > 0 ? completedCount / totalCount : 0.0;
}