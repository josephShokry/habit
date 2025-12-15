import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:tasky/data/models/task_model.dart';
import 'package:tasky/data/riverdrop/providers/tasks_provider.dart';

class TaskInfoDialog extends ConsumerStatefulWidget {
  final Task? taskToEdit;

  const TaskInfoDialog({super.key}) : taskToEdit = null;
  const TaskInfoDialog.edit({super.key, required this.taskToEdit});

  @override
  ConsumerState<TaskInfoDialog> createState() => _AddTaskDialogState();
}

class _AddTaskDialogState extends ConsumerState<TaskInfoDialog> {
  final TextEditingController _taskController = TextEditingController();
  
  bool get _isEditMode => widget.taskToEdit != null;

  @override
  void initState() {
    super.initState();
    if (widget.taskToEdit != null) {
      _taskController.text = widget.taskToEdit!.title;
    }
  }

  @override
  void dispose() {
    _taskController.dispose();
    super.dispose();
  }

  void _handleSaveTask() {
    if (_taskController.text.trim().isEmpty) {
      return;
    }
    if(_isEditMode){
      final updatedTask = widget.taskToEdit!.copyWith(title: _taskController.text.trim());
      ref.read(tasksProvider.notifier).updateTask(widget.taskToEdit!.key, updatedTask);
    }
    else{
      ref.read(tasksProvider.notifier).addTask(Task(_taskController.text.trim()));
    }
      Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
      ),
      title: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.primaryContainer,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(
              _isEditMode
              ? Icons.edit_note_rounded
              : Icons.add_task_rounded,
              color: Theme.of(context).colorScheme.primary,
            ),
          ),
          const SizedBox(width: 12),
          Text(_isEditMode ? "Edit Task": "New Task"),
        ],
      ),
      content: TextField(
        controller: _taskController,
        autofocus: true,
        decoration: InputDecoration(
          hintText: "Enter task title",
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          filled: true,
          fillColor: Theme.of(context).colorScheme.surfaceContainerHighest.withAlpha(77),
        ),
        onSubmitted: (_) => _handleSaveTask(),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text("Cancel"),
        ),
        FilledButton(
          onPressed: _handleSaveTask,
          child: Text(_isEditMode ? "Save" : "Add"),
        ),
      ],
    );
  }
}