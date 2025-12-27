import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:tasky/data/models/task_model.dart';
import 'package:tasky/data/riverdrop/providers/calendar_provider.dart';
import 'package:tasky/data/riverdrop/providers/tasks_provider.dart';
import 'package:tasky/data/riverdrop/providers/user_info_provider.dart';
import 'package:tasky/ui/pages/task_statistics_page.dart';
import 'package:tasky/ui/widgets/task_options_widget.dart';

class TaskWidget extends ConsumerWidget {
  final Task task;
  final int index;
  
  const TaskWidget({
    super.key,
    required this.task,
    required this.index,
  });

  void _openTaskStatisticsPage(BuildContext context, WidgetRef ref) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => TaskStatisticsPage(
          task: task,
        ),
      )
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return GestureDetector(
      onTap: () => _openTaskStatisticsPage(context, ref),
      child: Card(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 4),
          child: Row(
            children: [
              Checkbox(
                value: task.isCompletedForDate(ref.read(calendarProvider.notifier).selectedDate),
                onChanged: (value) {
                  ref.read(tasksProvider.notifier).toggleTaskCompletionState(
                    task.key!, 
                    ref.read(calendarProvider.notifier).selectedDate,
                  );
                  ref.read(userInfoProvider.notifier).addXp(value! ? 10 : -10);
                },
                shape: CircleBorder(),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  task.title,
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                    decoration: task.isCompletedForDate(ref.read(calendarProvider.notifier).selectedDate)
                        ? TextDecoration.lineThrough
                        : TextDecoration.none,
                    color: task.isCompletedForDate(ref.read(calendarProvider.notifier).selectedDate)
                        ? Colors.grey
                        : Colors.black87,
                  ),
                ),
              ),
              TaskOptionsWidget(
                task: task, 
              )
            ],
          ),
        ),
      ),
    );
  }
}