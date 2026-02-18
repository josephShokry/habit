import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:habit/core/utils/date_utils.dart';
import 'package:habit/core/utils/logger.dart';
import 'package:habit/data/models/day_progress.dart';
import 'package:habit/data/riverdrop/providers/habits_provider.dart';
import 'package:habit/data/riverdrop/providers/user_info_provider.dart';
import 'package:habit/ui/widgets/celebration_dialog_factory.dart';

class CelebrationListeners {
  CelebrationListeners._();
  
  static void setupListeners(BuildContext context, WidgetRef ref) {
    _listenToLevelChanges(context, ref);
    _listenToDayProgress(context, ref);
    _listenToHpChanges(context, ref);
  }
  
  static void _listenToLevelChanges(BuildContext context, WidgetRef ref) {
    ref.listen<int>(
      userInfoProvider.select((userInfo) => userInfo.level), 
      (previous, next) {

      if(next < previous!) return;
      logger.i('Level_completed: level changed the prev is $previous, the next is $next');
      
      showDialog(
        context: context, 
        builder: (BuildContext dialogContext) => CelebrationDialogFactory.levelUp(dialogContext, level: next),
      );
    });
  }
  
  static void _listenToDayProgress(BuildContext context, WidgetRef ref) {
    ref.listen<DayProgress>(dayProgressProvider, (previous, next) {
      if(previous == null || previous.date != next.date || previous.progress == 1 || next.progress < 1 || !next.date.isActive()) return;
      logger.i("Day_completed: the day progress has changed");
      
      showDialog(
        context: context, 
        builder: (BuildContext dialogContext) => CelebrationDialogFactory.habitsCompleted(dialogContext),
      );
    });
  }
  
  static void _listenToHpChanges(BuildContext context, WidgetRef ref) {
    ref.listen<int>(
      userInfoProvider.select((userInfo) => userInfo.hp),
      (previous, next) {

      if(previous! < next && next == 100){
        logger.i('Death: HP changed the prev is $previous, the next is $next');
        showDialog(
          context: context, 
          builder: (BuildContext dialogContext) => CelebrationDialogFactory.hpDroppedOut(context),
        );
        return;
      }

      int hpLost = previous - next;
      logger.i('HP_decrease: HP changed the prev is $previous, the next is $next');

      showDialog(
        context: context, 
        builder: (BuildContext dialogContext) => CelebrationDialogFactory.hpLoss(context, hpLost: hpLost),
      );
    });
  }
}