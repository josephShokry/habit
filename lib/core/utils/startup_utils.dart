import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:habit/core/utils/date_utils.dart';
import 'package:habit/data/riverdrop/providers/habits_provider.dart';
import 'package:habit/data/riverdrop/providers/user_info_provider.dart';

void handleAppStartupAndResume(WidgetRef ref) {
  final lastCheck = ref.read(userInfoProvider).lastUserLoginDate;
  final now = DateTime.now();
  
  if (lastCheck == null) {
    ref.read(userInfoProvider.notifier).setLastPunishmentCheckDate(now);
    return;
  }

  _checkForMissedPunishments(ref, lastCheck, now);
  _giveFirstLaunchRewardIfApplicable(ref);

  ref.read(userInfoProvider.notifier).setLastPunishmentCheckDate(now);
}

void _checkForMissedPunishments(WidgetRef ref, DateTime lastCheck, DateTime now) {
  final checkpointCount = lastCheck.countOfCheckPoints(now);
  
  if (checkpointCount == 0) {
    return;
  }
  
  final missedHabits = ref.read(habitsProvider.notifier).countNumberOfMissedHabits(
    DateTime(now.year, now.month, now.day),
    checkpointCount,
  );
  
  ref.read(userInfoProvider.notifier).punishForMissedHabits(missedHabits);
}

void _giveFirstLaunchRewardIfApplicable(WidgetRef ref) {
  final userInfo = ref.read(userInfoProvider);
  
  if (userInfo.isFirstLaunch) {
    ref.read(userInfoProvider.notifier).giveFirstLaunchRewards();
  }
}
