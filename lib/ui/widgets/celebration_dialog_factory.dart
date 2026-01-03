import 'package:flutter/material.dart';
import 'package:habit/ui/widgets/celebration_dialog.dart';

extension CelebrationDialogFactory on CelebrationDialog {
  // Factory for Habits Completed
  static CelebrationDialog habitsCompleted({String? customMessage}) {
    return CelebrationDialog(
      title: 'All Done!',
      icon: Icons.check_circle_rounded,
      color: Colors.green,
      emoji: '🎉',
      message: customMessage ?? 
          'You completed all your habits for today. Keep up the great work!',
    );
  }

  // Factory for Level Up
  static CelebrationDialog levelUp({required int level, String? customMessage,}) {
    return CelebrationDialog(
      title: 'Level Up!',
      icon: Icons.trending_up_rounded,
      color: Colors.amber,
      emoji: '🚀',
      message: customMessage ?? 
          'Your consistency is paying off. You\'re becoming better every day!',
      value: 'Level $level',
    );
  }

  // Factory for Streak Record
  static CelebrationDialog streakRecord({required int days, String? customMessage}) {
    return CelebrationDialog(
      title: 'New Record!',
      icon: Icons.local_fire_department_rounded,
      color: Colors.deepOrange,
      emoji: '🔥',
      message: customMessage ?? 
          'You\'ve broken your personal best streak. You\'re unstoppable!',
      value: '$days Days',
    );
  }

  static CelebrationDialog hpDroppedOut({String? customMessage}) {
    return CelebrationDialog(
      title: 'Game Over',
      icon: Icons.heart_broken_rounded,
      color: Colors.red,
      emoji: '💔',
      message: customMessage ?? 
          'Your HP reached zero. You\'ve lost all your levels and XP. But remember, every master was once a beginner. Start your journey again!',
    );
  }
}
