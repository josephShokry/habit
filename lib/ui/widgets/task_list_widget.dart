import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:tasky/data/riverdrop/providers/calendar_provider.dart';
import 'package:tasky/ui/widgets/task_widget.dart';

class TaskListWidget extends ConsumerWidget {
  const TaskListWidget({super.key});

  @override
  Widget build(BuildContext context, ref) {
    final todayTasks = ref.watch(todaysTasksProvider);
    
    return SliverPadding(
      padding: const EdgeInsets.fromLTRB(24, 0, 24, 24),
      sliver: SliverList(
        delegate: SliverChildBuilderDelegate(
          (context, index) {
            return Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: TaskEntryWidget(
                taskEntry: todayTasks[index], 
                index: index,
              ),
            );
          },
          childCount: todayTasks.length,
        ),
      ),
    );
  }
}