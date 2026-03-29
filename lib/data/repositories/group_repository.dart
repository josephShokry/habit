import 'package:habit/core/utils/logger.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:habit/data/models/habit/group_model.dart';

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
}