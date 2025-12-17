import 'package:tasky/data/models/task_model.dart';
import 'package:tasky/utils/date_utils.dart';

extension TaskStatistics on Task {
  int get numberOfCompletions => completionDates.length;

  int get currentStreak {
    int streak = 0;
    DateTime currentDay = DateTime.now();
    while(completionDates.contains(DateUtils.formateDateKey(currentDay))) {
      streak++;
      currentDay = currentDay.subtract(Duration(days: 1));
    }
    return streak;
  }
}
