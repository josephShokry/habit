import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:habit/core/utils/date_utils.dart';
import 'package:habit/data/riverdrop/providers/habits_provider.dart';
import 'package:habit/data/riverdrop/providers/user_info_provider.dart';

void checkForMissedPunishments(WidgetRef ref) {
  final lastCheck = ref.read(userInfoProvider).lastPunishmentCheckDate;
  final now = DateTime.now();
  
  if (lastCheck == null) {
    ref.read(userInfoProvider.notifier).setLastPunishmentCheckDate(now);
    return;
  }
  
  final checkpointCount = lastCheck.countOfCheckPoints(now);
  
  if (checkpointCount == 0) {
    return;
  }
  
  final missedHabits = ref.read(habitsProvider.notifier).countNumberOfMissedHabits(
    DateTime(now.year, now.month, now.day),
    checkpointCount,
  );
  
  ref.read(userInfoProvider.notifier).punishForMissedHabits(missedHabits);
  ref.read(userInfoProvider.notifier).setLastPunishmentCheckDate(now);
}
