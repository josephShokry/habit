import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:tasky/data/models/day_progress.dart';
import 'package:tasky/data/riverdrop/providers/calendar_provider.dart';
import 'package:tasky/data/riverdrop/providers/tasks_provider.dart';

class ProgressCardWidget extends ConsumerWidget {
  const ProgressCardWidget({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // ref.watch(tasksProvider);
    // final DayProgress dayProgress = ref.watch(tasksProvider.notifier).getProgressForDate(
    //   ref.read(calendarProvider.notifier).selectedDate,
    // );

    final DayProgress dayProgress = ref.watch(
      dayProgressProvider(
        ref.read(calendarProvider.notifier).selectedDate,
      ),
    );
    
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            Theme.of(context).colorScheme.primaryContainer,
            Theme.of(context).colorScheme.secondaryContainer,
          ],
        ),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Today's Progress",
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      color: Theme.of(context).colorScheme.onPrimaryContainer,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    "${dayProgress.completedCount} of ${dayProgress.totalCount} tasks completed",
                    style: TextStyle(
                      fontSize: 13,
                      color: Theme.of(context).colorScheme.onPrimaryContainer.withAlpha(200),
                    ),
                  ),
                ],
              ),
              Container(
                width: 60,
                height: 60,
                decoration: BoxDecoration(
                  color: Colors.white.withAlpha(77),
                  shape: BoxShape.circle,
                ),
                child: Center(
                  child: Text(
                    "${(dayProgress.progress * 100).toInt()}%",
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Theme.of(context).colorScheme.onPrimaryContainer,
                    ),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: LinearProgressIndicator(
              value: dayProgress.progress,
              minHeight: 8,
                backgroundColor: Colors.white.withAlpha(77),
              valueColor: AlwaysStoppedAnimation<Color>(
                Theme.of(context).colorScheme.onPrimaryContainer,
              ),
            ),
          ),
        ],
      ),
    );
  }
}