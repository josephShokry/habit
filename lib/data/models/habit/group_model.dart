import 'package:hive/hive.dart';
import 'package:uuid/uuid.dart';

part 'group_model.g.dart';

@HiveType(typeId: 3)
class Group extends HiveObject{
  @HiveField(0)
  String id;

  @HiveField(1)
  String name;

  @HiveField(2)
  String ownerId;

  @HiveField(3)
  bool isPrivate = false;

  Group({
    required this.id,
    required this.name,
    required this.ownerId,
    required this.isPrivate,
  });

  static Group defaultGroup({required String ownerId}) {
    return Group(
      id: const Uuid().v4(),
      name: "Default Group",
      ownerId: ownerId,
      isPrivate: true,
    );
  }
}