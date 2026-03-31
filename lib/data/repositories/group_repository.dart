import 'package:habit/core/utils/logger.dart';
import 'package:habit/core/utils/user_identity.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:habit/data/models/habit/group_model.dart';
import 'package:uuid/uuid.dart';

class GroupRepository {
  static const String _boxName = 'groups_box';
  
  Box<Group> get _box => Hive.box<Group>(_boxName);

  Future<void> addGroup(Group group) async {
    await _box.add(group);
  }

  List<Group> getAllGroups() {
    return _box.values.toList();
  }

  Future<void> deleteByKey(int key) async {
    await _box.delete(key);
    logger.i("Delete_group: a group was deleted");
  }

  Future<void> updateGroup(int key, Group group) async {
    await _box.put(key, group);
  }

  Future<Group?> getGroupById(String id) async {
    final groups = _box.values.where((group) => group.id == id);
    return groups.isNotEmpty ? groups.first : null;
  }

  Future<Group> getDefaultGroup() async {
    final ownerId = await UserIdentity.getId();
    final groups = _box.values.where((group) => group.ownerId == ownerId);
    if (groups.isEmpty) {
      final defaultGroup = _generateDefaultGroup(ownerId);
      await addGroup(defaultGroup);
      return defaultGroup;
    } else {
      return groups.first;
    }
  }

  Group _generateDefaultGroup(String ownerId) {
    return Group(
      id: const Uuid().v4(),
      name: "Default Group",
      ownerId: ownerId,
      isPrivate: true,
    );
  }
}
