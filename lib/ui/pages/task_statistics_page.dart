import 'package:flutter/material.dart';
import 'package:tasky/data/models/task_model.dart';
import 'package:tasky/ui/widgets/day_distribution_widget.dart';
import 'package:tasky/ui/widgets/hero_stats_widget.dart';
import 'package:tasky/ui/widgets/insights.dart';
import 'package:tasky/ui/widgets/section_title.dart';
import 'package:tasky/ui/widgets/weekly_heatmap_widget.dart';

class TaskStatisticsPage extends StatelessWidget {
  final Task task;

  const TaskStatisticsPage({super.key, required this.task});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    
    return Scaffold(
      backgroundColor: theme.colorScheme.surface,
      appBar: AppBar(
        title: Text(task.title),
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
            HeroStats(task: task),
            
            const SizedBox(height: 24),
            
            // Weekly Heatmap
            const SectionTitle(title: 'Weekly Activity'),
            const SizedBox(height: 12),
            WeeklyHeatmap(task: task),
            
            const SizedBox(height: 24),
            
            // Day Distribution
            const SectionTitle(title: 'Completion by Day'),
            const SizedBox(height: 12),
            DayDistribution(task: task),
            
            const SizedBox(height: 24),
            
            // Insights
            const SectionTitle(title: 'Insights'),
            const SizedBox(height: 12),
            Insights(task: task),
            
            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }
}