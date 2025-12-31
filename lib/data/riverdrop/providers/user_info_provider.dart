import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive/hive.dart';
import 'package:tasky/core/logger.dart';
import 'package:tasky/data/models/user_info.dart';

class UserInfoNotifier extends StateNotifier<UserInfo> {
  static const int missedHabitHpPunishmentValue = 10; 

  UserInfoNotifier(this.box)
      : super(box.get('user_info', defaultValue: UserInfo(xp: 0))!);

  final Box<UserInfo> box;

  void addXp(int amount) {
    final updated = state.addXp(amount);
    state = updated;
    logger.i('User XP updated: ${state.xp}, Level: ${state.level}');
    box.put('user_info', updated);
  }

  void _decreaseHp(int amount) {
    UserInfo updated = state.decreaseHp(amount);
    
    if (updated.isDead) {
      logger.i('💀 User has died! Firing death event...');
      updated = UserInfo(); // Reset to new user
    }
    
    state = updated;
    logger.i('User HP updated: ${state.hp}');
    box.put('user_info', updated);
  }

  void punishForMissedHabits(int numberOfMissedHabits) {
    int totalAmount = numberOfMissedHabits * missedHabitHpPunishmentValue;
    _decreaseHp(totalAmount);
  }

  void setLastPunishmentCheckDate(DateTime dateTime){
    final updated = state.copyWith(lastPunishmentCheckDate: dateTime);
    state = updated;
    box.put('user_info', updated);
  }
}

final userInfoProvider = StateNotifierProvider<UserInfoNotifier, UserInfo>((ref) {
  final box = Hive.box<UserInfo>('user_info_box');
  return UserInfoNotifier(box);
});

final userXpProvider = Provider<int>((ref) {
  final userInfo = ref.watch(userInfoProvider);
  return userInfo.xp;
});

final userLevelProvider = Provider<int>((ref) {
  final userInfo = ref.watch(userInfoProvider);
  return userInfo.level;
});

final userHpProvider = Provider<int>((ref) {
  final userInfo = ref.watch(userInfoProvider);
  return userInfo.hp;
});
