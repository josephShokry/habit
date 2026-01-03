import 'package:flutter/material.dart';
import 'package:habit/data/models/habit_model.dart';
import 'package:habit/data/models/habit_statistics.dart';
import 'package:habit/ui/widgets/stat_card_widget.dart';

class HeroStats extends StatelessWidget {
  final Habit habit;

  const HeroStats({super.key, required this.habit});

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
          value: habit.numberOfCompletions.toString(),
          color: Colors.blue,
        ),
        StatCard(
          icon: Icons.local_fire_department,
          label: 'Current Streak',
          value: '${habit.currentStreak} days',
          color: Colors.orange,
        ),
        StatCard(
          icon: Icons.trending_up,
          label: 'Longest Streak',
          value: '${habit.longestStreak} days',
          color: Colors.green,
        ),
        StatCard(
          icon: Icons.pie_chart,
          label: '30-Day Rate',
          value: '${habit.completionRateOfThisMonth.toStringAsFixed(0)}%',
          color: Colors.purple,
        ),
      ],
    );
  }
}