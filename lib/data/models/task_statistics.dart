import 'dart:math';

import 'package:tasky/data/models/task_model.dart';
import 'package:tasky/utils/date_utils.dart';

extension TaskStatistics on Task {
  int get numberOfCompletions => completionDates.length;

  int get currentStreak {
    int streak = 0;
    DateTime currentDay = DateTime.now();

    while(completionDates.contains(HDateUtils.formateDateKey(currentDay))) {
      streak++;
      currentDay = currentDay.subtract(const Duration(days: 1));
    }

    return streak;
  }

  int get longestStreak {
    if (completionDates.isEmpty) return 0;
    
    final sortedDates = completionDates.map((dateStr) {
      return HDateUtils.parseDateKey(dateStr);
    }).toList()..sort();

    int maxStreak = 1;
    int currentStreakCount = 1;

    for (int i = 1; i < sortedDates.length; i++) {      
      if (sortedDates[i].difference(sortedDates[i - 1]).inDays == 1) {
        currentStreakCount++;
        maxStreak = max(maxStreak, currentStreakCount);
      } else {
        currentStreakCount = 1;
      }
    }

    return maxStreak;
  }

  double get completionRateOfThisMonth {
    final now = DateTime.now();
    final daysInMonth = HDateUtils.daysInMonth(now);

    int completionsInThisMonth = 0;
    
    for (int i = 0; i < daysInMonth; i++) {
      final date = now.subtract(Duration(days: i));
      if (completionDates.contains(HDateUtils.formateDateKey(date))) {
        completionsInThisMonth++;
      }
    }
    
    return (completionsInThisMonth / daysInMonth) * 100;
  }

  Map<int, int> get completionsByDayOfWeek {
    final distribution = <int, int>{
      1: 0, 2: 0, 3: 0, 4: 0, 5: 0, 6: 0, 7: 0
    };

    for (final dateStr in completionDates) {
      final date = HDateUtils.parseDateKey(dateStr);
      distribution[date.weekday] = (distribution[date.weekday] ?? 0) + 1;
    }

    return distribution;
  }

  String get bestDayOfWeek {
    final distribution = completionsByDayOfWeek;
    if (distribution.values.every((count) => count == 0)) return 'No data yet';
    
    final maxEntry = distribution.entries.reduce((a, b) => a.value > b.value ? a : b);
    
    const dayNames = ['', 'Monday', 'Tuesday', 'Wednesday', 'Thursday', 'Friday', 'Saturday', 'Sunday'];
    return dayNames[maxEntry.key];
  }

  List<DateTime> get last7DaysCompletions {
    final now = DateTime.now();
    final last7Days = <DateTime>[];
    
    for (int i = 6; i >= 0; i--) {
      final date = now.subtract(Duration(days: i));
      if (completionDates.contains(HDateUtils.formateDateKey(date))) {
        last7Days.add(date);
      }
    }
    
    return last7Days;
  }
}