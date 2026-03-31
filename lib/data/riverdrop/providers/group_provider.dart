import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:habit/data/models/habit/group_model.dart';
import 'package:habit/data/repositories/group_repository.dart';
import 'package:habit/data/repositories/habits_repository.dart';
import 'package:habit/data/riverdrop/providers/repositories_provider.dart';

class GroupsNotifier extends StateNotifier<List<Group>> {
  final GroupRepository _repository;
  final HabitsRepository _habitsRepository;

  GroupsNotifier(this._repository, this._habitsRepository) : super([]) {
    _loadGroups();
  }

  Future<void> _loadGroups() async {
    final groups = _repository.getAllGroups();
    final Group defaultGroup = await _repository.getDefaultGroup();
    await _habitsRepository.assignOrphanHabitsToGroup(defaultGroup.id);

    state = groups;
  }

  Future<void> addGroup(Group group) async {
    await _repository.addGroup(group);
    _loadGroups();
  }

  Future<String> getDefaultGroupId() async {
    final defaultGroup = await _repository.getDefaultGroup();
    return defaultGroup.id;
  }
}

final groupsProvider = StateNotifierProvider<GroupsNotifier, List<Group>>((ref) {
  final repository = ref.watch(groupRepositoryProvider);
  final habitsRepository = ref.watch(habitsRepositoryProvider);
  return GroupsNotifier(repository, habitsRepository);
});
