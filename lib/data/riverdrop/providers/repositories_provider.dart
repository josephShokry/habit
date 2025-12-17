import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:tasky/data/repositories/tasks_repository.dart';

final tasksRepositoryProvider = Provider<TasksRepository>((ref) {
  return TasksRepository();
});