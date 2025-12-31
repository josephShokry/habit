import 'package:hive_flutter/hive_flutter.dart';

part 'user_info.g.dart';

@HiveType(typeId: 1)
class UserInfo extends HiveObject {
  static const int maxHp = 100;

  @HiveField(0)
  int xp;
  
  @HiveField(1)
  int level;
  
  @HiveField(2)
  int? _hp;

  @HiveField(3)
  DateTime? lastPunishmentCheckDate;

  int get hp => _hp ?? maxHp;
  bool get isDead => hp == 0? true: false;

  UserInfo({this.xp = 0, this.level = 0, int? hp, this.lastPunishmentCheckDate}) : _hp = hp;

  // UserInfo._Hive({this.xp = 0, this.level = 0, int? hp}) : _hp = hp;

  UserInfo addXp(int amount) {
    int totalXp = xp + amount + (level * 100);
    int newLevel = totalXp ~/ 100;
    int newXp = totalXp % 100;

    return copyWith(
      xp: newXp, 
      level: newLevel
    );
  }

  UserInfo decreaseHp(int amount) {
    int newHp = (hp - amount).clamp(0, maxHp);
    return copyWith(hp: newHp);
  }

  UserInfo copyWith({int? xp, int? level, int? hp, DateTime? lastPunishmentCheckDate}){
    return UserInfo(
      xp: xp ?? this.xp,
      level: level ?? this.level,
      hp: hp ?? this.hp,
      lastPunishmentCheckDate: lastPunishmentCheckDate ?? this.lastPunishmentCheckDate,
    );
  }
}