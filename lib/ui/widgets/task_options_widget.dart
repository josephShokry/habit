import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:tasky/data/models/task_entry_model.dart';
import 'package:tasky/data/models/task_model.dart';
import 'package:tasky/data/riverdrop/providers/tasks_provider.dart';
import 'package:tasky/ui/widgets/add_task_dialog.dart';

class TaskOptionsWidget extends ConsumerWidget {
  final TaskEntry taskEntry;
  final int taskIndex;

  const TaskOptionsWidget({
    super.key,
    required this.taskEntry,
    required this.taskIndex,
  });

  void _showEditTaskDialog(BuildContext context, Task taskToEdit) {
    showDialog(
      context: context,
      builder: (BuildContext dialogContext) => TaskInfoDialog.edit(taskToEdit: taskToEdit),
    );
  }

  void _showDeleteConfirmation(BuildContext context, WidgetRef ref) {
    showDialog(
      context: context,
      builder: (BuildContext dialogContext) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          title: Row(
            children: [
              Icon(
                Icons.warning_rounded,
                color: Colors.orange[700],
                size: 28,
              ),
              const SizedBox(width: 12),
              const Text('Delete Task?'),
            ],
          ),
          content: Text(
            'Are you sure you want to delete "${taskEntry.taskTitle}"?\n\nThis will only remove it from today.',
            style: const TextStyle(fontSize: 15),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(dialogContext).pop(),
              child: const Text('Cancel'),
            ),
            FilledButton(
              style: FilledButton.styleFrom(
                backgroundColor: Colors.red[700],
              ),
              onPressed: () {
                // Close dialog
                Navigator.of(dialogContext).pop();
                
                // Delete the task entry
                ref.read(tasksProvider.notifier).deleteTaskByKey(taskEntry.taskKey);
                
                // Show feedback
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text('${taskEntry.taskTitle} deleted'),
                    behavior: SnackBarBehavior.floating,
                    duration: const Duration(seconds: 3),
                  ),
                );
              },
              child: const Text('Delete'),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Row(
      children: [
        IconButton(
          icon: Icon(
            Icons.edit_outlined,
            color: Colors.grey[600],
            size: 22,
          ),
          onPressed: () => _showEditTaskDialog(context, ref.read(tasksProvider.notifier).getTaskByKey(taskEntry.taskKey)),
          tooltip: 'Edit task',
        ),
        IconButton(
          icon: Icon(
            Icons.delete_outline_rounded,
            color: Colors.grey[600],
            size: 22,
          ),
          onPressed: () => _showDeleteConfirmation(context, ref),
          tooltip: 'Delete task',
        ),
      ],
    );
  }
}