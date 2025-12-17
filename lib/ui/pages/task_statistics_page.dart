import 'package:flutter/material.dart';
import 'package:tasky/data/models/task_model.dart';
import 'package:tasky/data/models/task_statistics.dart';

class TaskStatisticsPage extends StatelessWidget {
  final Task task;

  const TaskStatisticsPage({super.key, required this.task});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Task Statistics'),
      ),
      body: Center(
        child: Column(
          children: [
            Text('Statistics for task: ${task.title}'),
            Text('Total completions: ${task.numberOfCompletions}'),
            Text('Current Streak: ${task.currentStreak}'),
          ],
        ),
      ),
    );
  }
}