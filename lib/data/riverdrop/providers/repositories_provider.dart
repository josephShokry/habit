import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:habit/data/repositories/tasks_repository.dart';

final habitsRepositoryProvider = Provider<TasksRepository>((ref) {
  return TasksRepository();
});