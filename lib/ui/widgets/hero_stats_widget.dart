import 'package:flutter/material.dart';
import 'package:tasky/data/models/task_model.dart';
import 'package:tasky/data/models/task_statistics.dart';
import 'package:tasky/ui/widgets/stat_card_widget.dart';

class HeroStats extends StatelessWidget {
  final Task task;

  const HeroStats({super.key, required this.task});

  @override
  Widget build(BuildContext context) {    
    return GridView.count(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisCount: 2,
      mainAxisSpacing: 12,
      crossAxisSpacing: 12,
      childAspectRatio: 1.3,
      children: [
        StatCard(
          icon: Icons.check_circle_outline,
          label: 'Total Completions',
          value: task.numberOfCompletions.toString(),
          color: Colors.blue,
        ),
        StatCard(
          icon: Icons.local_fire_department,
          label: 'Current Streak',
          value: '${task.currentStreak} days',
          color: Colors.orange,
        ),
        StatCard(
          icon: Icons.trending_up,
          label: 'Longest Streak',
          value: '${task.longestStreak} days',
          color: Colors.green,
        ),
        StatCard(
          icon: Icons.pie_chart,
          label: '30-Day Rate',
          value: '${task.completionRateOfThisMonth.toStringAsFixed(0)}%',
          color: Colors.purple,
        ),
      ],
    );
  }
}