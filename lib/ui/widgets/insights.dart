import 'package:flutter/material.dart';
import 'package:habit/data/models/habit_model.dart';
import 'package:habit/data/models/habit_statistics.dart';
import 'insight_row.dart';

class Insights extends StatelessWidget {
  final Habit habit;

  const Insights({super.key, required this.habit});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    
    return Container(
      decoration: BoxDecoration(
        color: isDark ? theme.colorScheme.surfaceContainerHighest : Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          InsightRow(
            icon: Icons.calendar_today,
            title: 'Best Day',
            value: habit.bestDayOfWeek,
          ),
          const Divider(height: 24),
          InsightRow(
            icon: Icons.history,
            title: 'Total Days Tracked',
            value: habit.numberOfCompletions > 0 
                ? '${habit.numberOfCompletions} days'
                : 'Start tracking today!',
          ),
        ],
      ),
    );
  }
}