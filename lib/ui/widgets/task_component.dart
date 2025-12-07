import 'package:flutter/material.dart';
import 'package:tasky/data/task_entry.dart';

class TaskEntryWidget extends StatefulWidget {
  final TaskEntry taskEntry;
  const TaskEntryWidget({
    super.key,
    required this.taskEntry,
  });

  @override
  State<TaskEntryWidget> createState() => _TaskEntryWidgetState();
}

class _TaskEntryWidgetState extends State<TaskEntryWidget> {
  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 6),
        child: Row(
          children: [
            Checkbox(
              value: widget.taskEntry.isCompleted,
              onChanged: (value) {
                setState(() {
                  widget.taskEntry.isCompleted = value!;
                });
              },
              shape: CircleBorder(),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                widget.taskEntry.task.title,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                  decoration: widget.taskEntry.isCompleted
                      ? TextDecoration.lineThrough
                      : TextDecoration.none,
                  color: widget.taskEntry.isCompleted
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