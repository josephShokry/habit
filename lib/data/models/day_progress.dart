import 'package:habit/data/models/habit_model.dart';

class DayProgress {
  final int completedCount;
  final int totalCount;
  final double progress;
  final DateTime date;

  DayProgress._({
    required this.completedCount,
    required this.totalCount,
    required this.progress,
    required this.date,
  });

  bool get isCompleted => completedCount == totalCount;

  static DayProgress fromHabits(List<Habit> habits, DateTime date) {
    int completedCount = habits.where((habit) => habit.isCompletedForDate(date)).length;
    int totalCount = habits.length;
    double progress = totalCount == 0 ? 0.0 : completedCount / totalCount;
    return DayProgress._(
      completedCount: completedCount,
      totalCount: totalCount,
      progress: progress,
      date: date,
    );
  }
}