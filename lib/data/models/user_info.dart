import 'package:hive_flutter/hive_flutter.dart';

part 'user_info.g.dart';

@HiveType(typeId: 1)
class UserInfo extends HiveObject {
  @HiveField(0)
  int xp;
  @HiveField(1)
  int level;

  UserInfo({this.xp = 0, this.level = 0});

  UserInfo addXp(int amount) {
    int totalXp = xp + amount + (level * 100);
    int newLevel = totalXp ~/ 100;
    int newXp = totalXp % 100;

    return UserInfo(xp: newXp, level: newLevel);
  }
}