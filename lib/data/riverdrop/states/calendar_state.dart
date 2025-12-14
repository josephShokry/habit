import 'package:tasky/data/models/task_entry_model.dart';
import 'package:tasky/data/models/task_model.dart';

class CalendarState {
  final Map<DateTime, List<TaskEntry>> tasksCalendar;

  CalendarState({
    required this.tasksCalendar,
  });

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