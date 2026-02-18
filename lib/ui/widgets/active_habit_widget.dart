import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:habit/core/utils/date_utils.dart';
import 'package:habit/core/utils/logger.dart';
import 'package:habit/data/riverdrop/providers/calendar_provider.dart';
import 'package:habit/data/riverdrop/providers/habits_provider.dart';
import 'package:habit/ui/styles/habit_text_style.dart';
import 'package:habit/ui/widgets/habit_widget.dart';

class ActiveHabitWidget extends AbstractHabitWidget {
  const ActiveHabitWidget({
    super.key,
    required super.habit,
    required super.index,
  });

  void _handleCheckboxTap(WidgetRef ref, DateTime selectedDate) {
    ref.read(habitsProvider.notifier).toggleHabitCompletionState(
      habit.key!,
      selectedDate,
    );
    logger.i("Habit_toggle: a habbit is toggled!");
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selectedDate = ref.watch(calendarProvider.notifier).selectedDate;
    final isCompleted = habit.isCompletedForDate(selectedDate);
    final isActive = selectedDate.isActive();

    final habitCard = Card(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(22, 4, 10, 4),
        child: Row(
          children: [
            Expanded(
              child: Opacity(
                opacity: isActive ? 1.0 : 0.8,
                child: Text(
                  habit.title,
                  style: Theme.of(context).textTheme.habitTitle(
                    isCompleted: isCompleted,
                    context: context,
                  ),
                ),
              ),
            ),
            const SizedBox(width: 12),
            Opacity(
              opacity: isActive ? 1.0 : 0.8,
              child: Transform.scale(
                scale: 1.3,
                child: Checkbox(
                  value: isCompleted,
                  onChanged: (value) => _handleCheckboxTap(ref, selectedDate),
                  shape: const CircleBorder(),
                ),
              ),
            ),
          ],
        ),
      ),
    );

    final gestureWidget = GestureDetector(
      onTap: () => openHabitStatisticsPage(context),
      onLongPress: () => showOptions(context),
      child: habitCard,
    );

    return Dismissible(
      key: ValueKey(habit.key),
      direction: DismissDirection.endToStart,
      background: Container(
        padding: const EdgeInsets.only(right: 20),
        alignment: Alignment.centerRight,
        color: Colors.blueGrey[700],
        child: const Icon(Icons.archive_outlined, color: Colors.white),
      ),
      confirmDismiss: (direction) async => true,
      onDismissed: (direction) {
        ref.read(habitsProvider.notifier).archiveHabit(habit.key);
        final messenger = ScaffoldMessenger.of(context);

        messenger.showSnackBar(
          SnackBar(
            content: Text('${habit.title} archived'),
            action: SnackBarAction(
              label: 'Undo',
              onPressed: () => ref.read(habitsProvider.notifier).unarchiveHabit(habit.key),
            ),
            behavior: SnackBarBehavior.floating,
          ),
        );

        Future.delayed(const Duration(seconds: 4), () {
          messenger.hideCurrentSnackBar();
        });
      },
      child: gestureWidget,
    );
  }
}
