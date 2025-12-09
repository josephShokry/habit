import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:tasky/data/models/task_entry_model.dart';
import 'package:tasky/data/riverdrop/providers/calendar_provider.dart';

class TaskEntryWidget extends ConsumerWidget {
  final TaskEntry taskEntry;
  final int index;
  
  const TaskEntryWidget({
    super.key,
    required this.taskEntry,
    required this.index,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 6),
        child: Row(
          children: [
            Checkbox(
              value: taskEntry.isCompleted,
              onChanged: (value) {
                ref.read(calendarProvider.notifier).toggleTask(index);
              },
              shape: CircleBorder(),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                taskEntry.task.title,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                  decoration: taskEntry.isCompleted
                      ? TextDecoration.lineThrough
                      : TextDecoration.none,
                  color: taskEntry.isCompleted
                      ? Colors.grey
                      : Colors.black87,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}