import 'package:flutter/material.dart';
import 'package:tasky/data/task_entry.dart';
import '../../data/task.dart';
import '../widgets/task_component.dart';

class TasksPage extends StatelessWidget {
  TasksPage({super.key});

  var tasks = [
    Task("task1"),
    Task("task2"),
    Task("task3")
  ];

  late var todayTasks = tasks.map((t) => TaskEntry(t)).toList();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        title: const Text(
          "Tasky",
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 24,
          ),
        ),
        centerTitle: false,
        elevation: 0,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Today's Tasks",
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.w600,
                color: Colors.grey[700],
              ),
            ),
            const SizedBox(height: 16),
            Expanded(
              child: ListView.separated(
                itemCount: todayTasks.length,
                separatorBuilder: (context, index) => const SizedBox(height: 2),
                itemBuilder: (context, index) {
                  return TaskEntryWidget(taskEntry: todayTasks[index]);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}