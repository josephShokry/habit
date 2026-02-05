import 'dart:math';

import 'package:hive_flutter/hive_flutter.dart';

part 'user_info.g.dart';

@HiveType(typeId: 1)
class UserInfo extends HiveObject {
  static const int _levelXpFactor = 50; //amount of xp requirment increased between levels

  @HiveField(0)
  int xp;
  
  @HiveField(1)
  int level;
  
  @HiveField(2)
  int? _hp;

  @HiveField(3)
  DateTime? lastUserLoginDate;

  @HiveField(4)
  int? _coins;

  @HiveField(5, defaultValue: 100)
  int maxHp = 100;

  int get hp => _hp ?? maxHp;
  bool get isDead => hp == 0? true: false;
  int get xpRequiredForNextLevel => (level + 1) * _levelXpFactor;
  int get coins => _coins ?? 0;

  UserInfo({
    this.xp = 0,
    this.level = 0,
    int? hp,
    this.lastUserLoginDate,
    int? coins,
    this.maxHp = 100
  }) : 
    _hp = hp, 
    _coins = coins;

  UserInfo addXp(int amount) {
    int totalXp = _currentTotalXp() + amount;
    var (newLevel, newXp) = _splitToLevelAndXp(totalXp);

    return copyWith(
      xp: newXp, 
      level: newLevel
    );
  }

  UserInfo decreaseHp(int amount) {
    int newHp = (hp - amount).clamp(0, maxHp);
    return copyWith(hp: newHp);
  }

  UserInfo addCoins(int amount) {
    if(amount < 0) {
      throw Exception("coins amount that will be added have to be positive");
    }

    return copyWith(coins: coins + amount);
  }

  UserInfo consumeCoins(int amount){
    if(amount > coins || amount < 0) {
      throw Exception("amount is negative or coins are not enough");
    }
    
    return copyWith(coins: coins - amount);
  }

  UserInfo restoreHealth(int hpRestore) {
    int newHp = (hp + hpRestore).clamp(0, maxHp);
    return copyWith(hp: newHp);
  }

  UserInfo increaseMaxHpBy(int amount) {
    return copyWith(maxHp: maxHp + amount);
  }

  UserInfo copyWith({int? xp, int? level, int? hp, DateTime? lastUserLoginDate, int? coins, int? maxHp}) {
    return UserInfo(
      xp: xp ?? this.xp,
      level: level ?? this.level,
      hp: hp ?? this.hp,
      lastUserLoginDate: lastUserLoginDate ?? this.lastUserLoginDate,
      coins: coins ?? this.coins,
      maxHp: maxHp ?? this.maxHp,
    );
  }

  int _currentTotalXp(){
    return _totalXpToReachLevel(level) + xp;
  }

  int _totalXpToReachLevel(int level){
    return _levelXpFactor * level * (level + 1) ~/ 2;
  }

  (int level, int xp) _splitToLevelAndXp(int totalXp) {
    double f = _levelXpFactor.toDouble();

    int level = ((-1 + sqrt(1 + 8 * totalXp / f)) / 2).floor();

    int xpUsedForLevel = _totalXpToReachLevel(level);
    int xp = totalXp - xpUsedForLevel;

    return (level, xp);
  }
}