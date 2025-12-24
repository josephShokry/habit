import 'package:tasky/data/models/task_model.dart';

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

  static DayProgress fromTasks(List<Task> tasks, DateTime date) {
    int completedCount = tasks.where((task) => task.isCompletedForDate(date)).length;
    int totalCount = tasks.length;
    double progress = totalCount == 0 ? 0.0 : completedCount / totalCount;
    return DayProgress._(
      completedCount: completedCount,
      totalCount: totalCount,
      progress: progress,
      date: date,
    );
  }
}