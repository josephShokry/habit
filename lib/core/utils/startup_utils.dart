import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:habit/core/utils/date_utils.dart';
import 'package:habit/data/riverdrop/providers/habits_provider.dart';
import 'package:habit/data/riverdrop/providers/user_info_provider.dart';

void handleAppStartupAndResume(WidgetRef ref) {
  final DateTime? lastCheck = ref.read(userInfoProvider).lastUserLoginDate;
  final now = DateTime.now();
  
  if (lastCheck == null || lastCheck.countOfCheckPoints(now) == 0) {
    ref.read(userInfoProvider.notifier).setLastUserLoginDate(now);
    return;
  }

  handleOnceDaily(ref);

  ref.read(userInfoProvider.notifier).setLastUserLoginDate(now);
}

void handleOnceDaily(WidgetRef ref) {
  final lastCheck = ref.read(userInfoProvider).lastUserLoginDate!;
  final now = DateTime.now();

  _checkForMissedPunishments(ref, lastCheck, now);
  _giveFirstLaunchReward(ref);
  _rewardForYesterdayCompletion(ref, now);
}

void _checkForMissedPunishments(WidgetRef ref, DateTime lastCheck, DateTime now) {
  final checkpointCount = lastCheck.countOfCheckPoints(now);
  
  final missedHabits = ref.read(habitsProvider.notifier).countNumberOfMissedHabits(
    DateTime(now.year, now.month, now.day),
    checkpointCount,
  );
  
  ref.read(userInfoProvider.notifier).punishForMissedHabits(missedHabits);
}

void _giveFirstLaunchReward(WidgetRef ref) {  
  ref.read(userInfoProvider.notifier).giveFirstLaunchRewards();
}

void _rewardForYesterdayCompletion(WidgetRef ref, DateTime now) {
  final yesterday = DateTime(now.year, now.month, now.day).subtract(const Duration(days: 1));  

  if (ref.read(dayProgressFamilyProvider(yesterday)).isCompleted) {
    ref.read(userInfoProvider.notifier).giveDayProgressCompletionReward();
  }
}
