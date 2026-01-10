import 'package:flutter/material.dart';
import 'package:habit/ui/widgets/celebration_dialog.dart';
import 'package:habit/l10n/app_localizations.dart';

extension CelebrationDialogFactory on CelebrationDialog {
  // Factory for Habits Completed
  static CelebrationDialog habitsCompleted(BuildContext context, {String? customMessage}) {
    return CelebrationDialog(
      title: AppLocalizations.of(context)!.all_done,
      icon: Icons.check_circle_rounded,
      color: Colors.green,
      emoji: '🎉',
      message: customMessage ?? AppLocalizations.of(context)!.habits_completed_message,
    );
  }

  // Factory for Level Up
  static CelebrationDialog levelUp(BuildContext context, {required int level, String? customMessage,}) {
    return CelebrationDialog(
      title: AppLocalizations.of(context)!.level_up,
      icon: Icons.trending_up_rounded,
      color: Colors.amber,
      emoji: '🚀',
      message: customMessage ?? AppLocalizations.of(context)!.level_up_message,
      value: AppLocalizations.of(context)!.level_value(level),
    );
  }

  // Factory for Streak Record
  static CelebrationDialog streakRecord(BuildContext context, {required int days, String? customMessage}) {
    return CelebrationDialog(
      title: AppLocalizations.of(context)!.new_record,
      icon: Icons.local_fire_department_rounded,
      color: Colors.deepOrange,
      emoji: '🔥',
      message: customMessage ?? AppLocalizations.of(context)!.new_record_message,
      value: AppLocalizations.of(context)!.days_value(days),
    );
  }

  static CelebrationDialog hpDroppedOut(BuildContext context, {String? customMessage}) {
    return CelebrationDialog(
      title: AppLocalizations.of(context)!.game_over,
      icon: Icons.heart_broken_rounded,
      color: Colors.red,
      emoji: '💔',
      message: customMessage ?? AppLocalizations.of(context)!.game_over_message,
    );
  }

  static CelebrationDialog hpLoss(
    BuildContext context, { required int hpLost, required int missedHabits, String? customMessage,}) {
    final habits = missedHabits == 1 ? 'habit' : 'habits';
    
    return CelebrationDialog(
      title: AppLocalizations.of(context)!.hp_lost,
      icon: Icons.favorite_border_rounded,
      color: Colors.orange,
      emoji: '💔',
      message: customMessage ?? 
        AppLocalizations.of(context)!.hp_loss_message(missedHabits, habits),
      value: AppLocalizations.of(context)!.hp_loss_value(hpLost),
    );
  }
}
