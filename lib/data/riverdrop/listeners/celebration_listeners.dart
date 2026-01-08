import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:habit/core/logger.dart';
import 'package:habit/data/models/day_progress.dart';
import 'package:habit/data/riverdrop/providers/habits_provider.dart';
import 'package:habit/data/riverdrop/providers/user_info_provider.dart';
import 'package:habit/ui/widgets/celebration_dialog_factory.dart';

class CelebrationListeners {
  CelebrationListeners._();
  
  static void setupListeners(BuildContext context, WidgetRef ref) {
    _listenToLevelChanges(context, ref);
    _listenToDayProgress(context, ref);
  }
  
  static void _listenToLevelChanges(BuildContext context, WidgetRef ref) {
    ref.listen<int>(userLevelProvider, (previous, next) {
      logger.i('level changed the prev is $previous, the next is $next');
      if(next < previous!) return;
      
      showDialog(
        context: context, 
        builder: (BuildContext dialogContext) => CelebrationDialogFactory.levelUp(dialogContext, level: next),
      );
    });
  }
  
  static void _listenToDayProgress(BuildContext context, WidgetRef ref) {
    ref.listen<DayProgress>(dayProgressProvider, (previous, next) {
      logger.i("the day progress has changed");
      if(previous == null || previous.date != next.date || previous.progress == 1 || next.progress < 1) return;
      
      showDialog(
        context: context, 
        builder: (BuildContext dialogContext) => CelebrationDialogFactory.habitsCompleted(dialogContext),
      );
    });
  }
  
  // static void _listenToDeathEvents(BuildContext context, WidgetRef ref) {
  //   final notifier = ref.read(userInfoProvider.notifier);
    
  //   _deathSubscription?.cancel();
    
  //   _deathSubscription = notifier.deathEvents.listen((_) {
  //     // Check if widget is still mounted
  //     if (!context.mounted) {
  //       logger.w('Death event received but context not mounted');
  //       return;
  //     }
      
  //     logger.i('💀 Death event caught! Showing dialog...');
  //     showDialog(
  //       context: context,
  //       builder: (ctx) => CelebrationDialogFactory.hpDroppedOut(),
  //     );
  //   });
  // }
  
  // static void dispose() {
  //   _deathSubscription?.cancel();
  //   _deathSubscription = null;
  // }
}