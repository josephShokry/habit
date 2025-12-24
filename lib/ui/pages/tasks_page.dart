import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:tasky/data/riverdrop/providers/calendar_provider.dart';
import 'package:tasky/ui/widgets/add_task_dialog.dart';
import 'package:tasky/ui/widgets/celebration_dialog_factory.dart';
import 'package:tasky/ui/widgets/progress_card_widget.dart';
import 'package:tasky/ui/widgets/task_list_widget.dart';
import 'package:tasky/utils/date_utils.dart';

class TasksPage extends ConsumerWidget {
  final VoidCallback onThemeToggle;
  
  const TasksPage({super.key, required this.onThemeToggle});

  void _showAddTaskDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext dialogContext) => const TaskInfoDialog(),
    );
  }

  void _showAchivementDialog(BuildContext context) {
    showDialog(
      context: context, 
      builder: (BuildContext dialogContext) => CelebrationDialogFactory.levelUp(level: 10),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final date = ref.watch(calendarProvider);
    String fullDate = "${date.day} ${date.monthName}, ${date.year}";
    
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          // Modern App Bar with gradient
          SliverAppBar(
            expandedHeight: 160,
            floating: false,
            pinned: true,
            backgroundColor: Theme.of(context).scaffoldBackgroundColor,
            flexibleSpace: FlexibleSpaceBar(
              background: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      Theme.of(context).colorScheme.primary,
                      Theme.of(context).colorScheme.secondary,
                    ],
                  ),
                ),
                child: SafeArea(
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(24, 40, 24, 5),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              "Tasky",
                              style: Theme.of(context).textTheme.displayLarge?.copyWith(
                                color: Colors.white,
                              ),
                            ),
                            IconButton(
                              icon: Icon(
                                Theme.of(context).brightness == Brightness.dark
                                    ? Icons.light_mode_rounded
                                    : Icons.dark_mode_rounded,
                                color: Colors.white,
                              ),
                              onPressed: onThemeToggle,
                            ),
                          ],
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            IconButton(
                              icon: Icon(
                                Icons.chevron_left_rounded,
                                color: Colors.white70,
                              ),
                              onPressed: () => ref.read(calendarProvider.notifier).goToPreviousDay(),
                            ),
                            Text(
                              fullDate,
                              style: const TextStyle(
                                color: Colors.white70,
                                fontSize: 14,
                                fontWeight: FontWeight.w400,
                              ),
                            ),
                            IconButton(
                              icon: Icon(
                                Icons.chevron_right_rounded,
                                color: Colors.white70,
                              ),
                              onPressed: () => ref.read(calendarProvider.notifier).goToNextDay(),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),

          // Content
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Progress Card
                  ProgressCardWidget(),

                  const SizedBox(height: 32),

                  // Section Header
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "Tasks",
                        style: Theme.of(context).textTheme.titleLarge,
                      ),
                      TextButton.icon(
                        onPressed: () => _showAddTaskDialog(context),
                        icon: const Icon(Icons.add_rounded, size: 20),
                        label: const Text("Add Task"),
                      ),
                      TextButton.icon(
                        onPressed: () => _showAchivementDialog(context),
                        label: const Text("achivement"),
                      ),
                    ],
                  ),

                  const SizedBox(height: 16),
                ],
              ),
            ),
          ),

          // Task List
          TaskListWidget(),
        ],
      ),
    );
  }
}