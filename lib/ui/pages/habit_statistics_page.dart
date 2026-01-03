import 'package:flutter/material.dart';
import 'package:habit/data/models/habit_model.dart';
import 'package:habit/ui/widgets/day_distribution_widget.dart';
import 'package:habit/ui/widgets/hero_stats_widget.dart';
import 'package:habit/ui/widgets/insights.dart';
import 'package:habit/ui/widgets/section_title.dart';
import 'package:habit/ui/widgets/weekly_heatmap_widget.dart';

class HabitStatisticsPage extends StatelessWidget {
  final Habit habit;

  const HabitStatisticsPage({super.key, required this.habit});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    
    return Scaffold(
      backgroundColor: theme.colorScheme.surface,
      appBar: AppBar(
        title: Text(habit.title),
        centerTitle: true,
        elevation: 0,
        backgroundColor: theme.colorScheme.surface,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Hero Stats Cards
            HeroStats(habit: habit),
            
            const SizedBox(height: 24),
            
            // Weekly Heatmap
            const SectionTitle(title: 'Weekly Activity'),
            const SizedBox(height: 12),
            WeeklyHeatmap(habit: habit),
            
            const SizedBox(height: 24),
            
            // Day Distribution
            const SectionTitle(title: 'Completion by Day'),
            const SizedBox(height: 12),
            DayDistribution(habit: habit),
            
            const SizedBox(height: 24),
            
            // Insights
            const SectionTitle(title: 'Insights'),
            const SizedBox(height: 12),
            Insights(habit: habit),
            
            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }
}