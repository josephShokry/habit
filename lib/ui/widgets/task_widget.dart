import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:tasky/data/models/task_model.dart';
import 'package:tasky/data/riverdrop/providers/calendar_provider.dart';
import 'package:tasky/data/riverdrop/providers/tasks_provider.dart';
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

  void _openTaskStatisticsPage(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => TaskStatisticsPage(task: task),
      )
    );
  }

  void _handleCheckboxTap(BuildContext context, WidgetRef ref, DateTime selectedDate, bool isActive) {
    if (isActive) {
      // Date is active - toggle task
      ref.read(tasksProvider.notifier).toggleTaskCompletionState(
        task.key!, 
        selectedDate,
      );
    } else {
      // Date is not active - show simple message
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Row(
            children: [
              Icon(Icons.lock_clock, color: Colors.white70, size: 20),
              const SizedBox(width: 12),
              Expanded(
                child: Text('Habits can only be edited today or yesterday before 6 AM'),
              ),
            ],
          ),
          behavior: SnackBarBehavior.floating,
          duration: const Duration(seconds: 2),
          backgroundColor: Colors.grey[700],
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selectedDate = ref.watch(calendarProvider.notifier).selectedDate;
    final isCompleted = task.isCompletedForDate(selectedDate);
    final isActive = ref.read(tasksProvider.notifier).isActiveForDate(selectedDate);

    return GestureDetector(
      onTap: () => _openTaskStatisticsPage(context),
      child: Card(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 4),
          child: Row(
            children: [
              Opacity(
                opacity: isActive ? 1.0 : 0.4,
                child: Checkbox(
                  value: isCompleted,
                  onChanged: (value) => _handleCheckboxTap(context, ref, selectedDate, isActive),
                  shape: const CircleBorder(),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  task.title,
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                    decoration: isCompleted
                        ? TextDecoration.lineThrough
                        : TextDecoration.none,
                    color: isCompleted
                        ? Colors.grey
                        : Colors.black87,
                  ),
                ),
              ),
              TaskOptionsWidget(task: task)
            ],
          ),
        ),
      ),
    );
  }
}