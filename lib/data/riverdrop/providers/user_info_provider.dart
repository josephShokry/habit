import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive/hive.dart';
import 'package:habit/data/models/user_info.dart';

class UserInfoNotifier extends StateNotifier<UserInfo> {
  static const int missedHabitHpPunishmentValue = 10; 

  UserInfoNotifier(this.box)
      : super(box.get('user_info', defaultValue: UserInfo(xp: 0))!);

  final Box<UserInfo> box;

  void addXp(int amount) {
    final updated = state.addXp(amount);
    _update(updated);
  }

  void _decreaseHp(int amount) {
    UserInfo updated = state.decreaseHp(amount);
    
    if (updated.isDead) {
      updated = updated.copyWith(
        xp:0, 
        level:0, 
        hp: UserInfo.maxHp
      ); // Reset to new user
    }
    
    _update(updated);
  }

  void punishForMissedHabits(int numberOfMissedHabits) {
    int totalAmount = numberOfMissedHabits * missedHabitHpPunishmentValue;
    _decreaseHp(totalAmount);
  }

  void setLastUserLoginDate(DateTime dateTime){
    final updated = state.copyWith(lastUserLoginDate: dateTime);
    _update(updated);
  }

  void giveFirstLaunchRewards() {
    addCoins(1);
  }

  void giveDayProgressCompletionReward() {
    addCoins(10);
  }

  void addCoins(int amount){
    UserInfo updated = state.addCoins(amount);
    _update(updated);
  }

  void consumeCoins(int amount){
    UserInfo updated = state.consumeCoins(amount);
    _update(updated);
  }

  void restoreHealth(int hpRestore) {
    UserInfo updated = state.restoreHealth(hpRestore);
    _update(updated);
  }

  // void increaseMaxHealthBy(int hpIncrease) {
  //   UserInfo updated = state.increaseMaxHealthBy(hpIncrease);
  //   _update(updated);
  // }
  
  void _update(UserInfo updated){
    state = updated;
    box.put('user_info', updated);
  }
}

final userInfoProvider = StateNotifierProvider<UserInfoNotifier, UserInfo>((ref) {
  final box = Hive.box<UserInfo>('user_info_box');
  return UserInfoNotifier(box);
});
