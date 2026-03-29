import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:habit/data/repositories/group_repository.dart';
import 'package:habit/data/repositories/habits_repository.dart';

final habitsRepositoryProvider = Provider<HabitsRepository>((ref) {
  return HabitsRepository();
});

final groupRepositoryProvider = Provider<GroupRepository>((ref) {
  return GroupRepository();
});