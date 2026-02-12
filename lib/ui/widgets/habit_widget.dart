import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:habit/core/utils/logger.dart';
import 'package:habit/data/models/habit_model.dart';
import 'package:habit/data/riverdrop/providers/calendar_provider.dart';
import 'package:habit/data/riverdrop/providers/habits_provider.dart';
import 'package:habit/ui/pages/habit_statistics_page.dart';
import 'package:habit/ui/widgets/habit_options_menu.dart';
import 'package:habit/ui/styles/habit_text_style.dart';
import 'package:habit/l10n/app_localizations.dart';

class HabitWidget extends ConsumerWidget {
  final Habit habit;
  final int index;
  
  const HabitWidget({
    super.key,
    required this.habit,
    required this.index,
  });
  
  bool get isArchived => habit.isArchived;

  void _openHabitStatisticsPage(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => HabitStatisticsPage(habit: habit),
      )
    );
  }

  void _showOptions(BuildContext context) {
    showModalBottomSheet(
      context: context,
      builder: (BuildContext sheetContext) {
        return HabitOptionsMenu(habit: habit);
      }
    );
  }

  void _handleCheckboxTap(BuildContext context, WidgetRef ref, DateTime selectedDate, bool isActive) {
    if (isActive) {
      // Date is active - toggle habit
      ref.read(habitsProvider.notifier).toggleHabitCompletionState(
        habit.key!, 
        selectedDate,
      );
      logger.i("Habit_toggle: a habbit is toggled!");
    } else {
      // Date is not active - show simple message
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Row(
            children: [
              Icon(Icons.lock_clock, color: Colors.white70, size: 20),
              const SizedBox(width: 12),
              Expanded(
                child: Text(AppLocalizations.of(context)!.snack_toggle_limit),
              ),
            ],
          ),
          behavior: SnackBarBehavior.floating,
          duration: const Duration(seconds: 4),
          backgroundColor: Colors.grey[700],
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selectedDate = ref.watch(calendarProvider.notifier).selectedDate;
    final isCompleted = habit.isCompletedForDate(selectedDate);
    final isActive = ref.read(habitsProvider.notifier).isActiveForDate(selectedDate);

    final habitCard = Card(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(22, 4, 10, 4),
        child: Row(
          children: [
            Expanded(
              child: Opacity(
                opacity: (isActive || isArchived) ? 1.0 : 0.4,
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
            if (!isArchived)
              Opacity(
                opacity: isActive ? 1.0 : 0.4,
                child: Transform.scale(
                  scale: 1.3,
                  child: Checkbox(
                    value: isCompleted,
                    onChanged: (value) => _handleCheckboxTap(context, ref, selectedDate, isActive),
                    shape: const CircleBorder(),
                  ),
                ),
              ),
          ],
        ),
      ),
    );

    final gestureWidget = GestureDetector(
      onTap: () => _openHabitStatisticsPage(context),
      onLongPress: () => _showOptions(context),
      child: isArchived ? Opacity(opacity: 0.6, child: habitCard) : habitCard,
    );

    if (isArchived) {
      return gestureWidget;
    }

    // For non-archived habits, wrap with Dismissible for swipe-to-archive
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