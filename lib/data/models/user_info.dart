import 'package:hive_flutter/hive_flutter.dart';

part 'user_info.g.dart';

@HiveType(typeId: 0)
class UserInfo extends HiveObject {
  @HiveField(0)
  int _xp;

  UserInfo({int? xp}) : _xp = xp ?? 0;

  int get userLevel => _xp ~/ 100;

  int get xp => _xp % 100;

  void addXp(int amount) {
    _xp += amount;
    save();
  }
}