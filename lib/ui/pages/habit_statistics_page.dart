import 'package:flutter/material.dart';
import 'package:flutter_heatmap_calendar/flutter_heatmap_calendar.dart';
import 'package:habit/data/models/habit_model.dart';
import 'package:habit/ui/widgets/day_distribution_widget.dart';
import 'package:habit/ui/widgets/hero_stats_widget.dart';
import 'package:habit/ui/widgets/insights.dart';
import 'package:habit/ui/widgets/section_title.dart';
import 'package:habit/ui/widgets/weekly_heatmap_widget.dart';
import 'package:habit/l10n/app_localizations.dart';
import 'package:habit/core/utils/date_utils.dart';

class HabitStatisticsPage extends StatelessWidget {
  final Habit habit;

  const HabitStatisticsPage({super.key, required this.habit});

  @override
  Widget build(BuildContext context) {    
    return Scaffold(
      appBar: AppBar(
        title: Text(habit.title),
        centerTitle: true,
        elevation: 0,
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
            SectionTitle(title: AppLocalizations.of(context)!.weekly_activity),
            const SizedBox(height: 12),
            WeeklyHeatmap(habit: habit),
            
            const SizedBox(height: 24),

            // Calendar
            SectionTitle(title: AppLocalizations.of(context)!.calendar),
            const SizedBox(height: 12),
            LayoutBuilder(
              builder: (context, constraints) {
                const double weekWidth = 29;
                final weeksThatFit = (constraints.maxWidth / weekWidth).floor();
                final daysThatFit = weeksThatFit * 7;

                final startDate = HDateTime.today.subtract(
                  Duration(days: daysThatFit),
                );

                return HeatMap(
                  datasets: {
                    for (final d in habit.completionDates) d: 1,
                  },
                  colorsets: {
                    1: Colors.blue,
                  },
                  startDate: startDate,
                  showText: true,
                  showColorTip: false,
                  margin: const EdgeInsets.all(1.5),
                  borderRadius: 3,
                  defaultColor: Theme.of(context).colorScheme.surfaceContainerHighest,
                  textColor: Theme.of(context).colorScheme.secondary,
                  fontSize: 11,
                );
              },
            ),

            const SizedBox(height: 24),
            
            // Day Distribution
            SectionTitle(title: AppLocalizations.of(context)!.completion_by_day),
            const SizedBox(height: 12),
            DayDistribution(habit: habit),
            
            const SizedBox(height: 24),
            
            // Insights
            SectionTitle(title: AppLocalizations.of(context)!.insights),
            const SizedBox(height: 12),
            Insights(habit: habit),
            
            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }
}