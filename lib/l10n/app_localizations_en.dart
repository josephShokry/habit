// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Habit';

  @override
  String get habits => 'Habits';

  @override
  String get addHabit => 'Add Habit';

  @override
  String get calendar => 'Calendar';

  @override
  String get completed => 'Completed';

  @override
  String get todayProgress => 'Today\'s Progress';

  @override
  String get hp => 'HP';

  @override
  String get xp => 'XP';

  @override
  String habitsSummary(Object completed, Object total) {
    return '$completed/$total habits';
  }

  @override
  String levelShort(Object level) {
    return 'Lv $level';
  }

  @override
  String get editHabit => 'Edit Habit';

  @override
  String get newHabit => 'New Habit';

  @override
  String get enterHabitTitle => 'Enter habit title';

  @override
  String get cancel => 'Cancel';

  @override
  String get save => 'Save';

  @override
  String get add => 'Add';

  @override
  String get deleteHabitConfirmationTitle => 'Delete Habit?';

  @override
  String deleteHabitConfirmationMessage(Object title) {
    return 'Are you sure you want to delete \"$title\"?\n\nThis will be removed from previous days too.';
  }

  @override
  String get delete => 'Delete';

  @override
  String habitDeleted(Object title) {
    return '$title deleted';
  }

  @override
  String get updateAvailableTitle => 'Update Available';

  @override
  String get updateAvailableMessage =>
      'There is an update available.\n\nYou can download the latest version of Habit from this link.';

  @override
  String get later => 'Later';

  @override
  String get update => 'Update';

  @override
  String get snack_toggle_limit =>
      'Habits can only be toggled today or yesterday before 6 AM';

  @override
  String get all_done => 'All Done!';

  @override
  String get habits_completed_message =>
      'You completed all your habits for today. Keep up the great work!';

  @override
  String get level_up => 'Level Up!';

  @override
  String get level_up_message =>
      'Your consistency is paying off. You\'re becoming better every day!';

  @override
  String level_value(Object level) {
    return 'Level $level';
  }

  @override
  String get new_record => 'New Record!';

  @override
  String get new_record_message =>
      'You\'ve broken your personal best streak. You\'re unstoppable!';

  @override
  String days_value(Object days) {
    return '$days Days';
  }

  @override
  String get game_over => 'Game Over';

  @override
  String get game_over_message =>
      'Your HP reached zero. You\'ve lost all your levels and XP. But remember, every master was once a beginner. Start your journey again!';

  @override
  String get hp_lost => 'Health Depleted';

  @override
  String hp_loss_message(int missedHabits, String habits) {
    return 'Yesterday\'s $missedHabits missed $habits hurt, but today is your comeback. Ready to recover?';
  }

  @override
  String hp_loss_value(int hpLost) {
    return '-$hpLost HP';
  }

  @override
  String get weekly_activity => 'Weekly Activity';

  @override
  String get completion_by_day => 'Completion by Day';

  @override
  String get insights => 'Insights';
}
