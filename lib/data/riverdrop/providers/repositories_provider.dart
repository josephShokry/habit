import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:tasky/data/repositories/caldendar_repository.dart';
import 'package:tasky/data/repositories/tasks_repository.dart';

final tasksRepositoryProvider = Provider<TasksRepository>((ref) {
  return TasksRepository();
});

final calendarRepositoryProvider = Provider<CalendarRepository>((ref) {
  return CalendarRepository();
});