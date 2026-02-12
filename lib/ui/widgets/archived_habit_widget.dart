import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:habit/data/riverdrop/providers/calendar_provider.dart';
import 'package:habit/ui/styles/habit_text_style.dart';
import 'package:habit/ui/widgets/habit_widget.dart';

class ArchivedHabitWidget extends AbstractHabitWidget {
  const ArchivedHabitWidget({
    super.key,
    required super.habit,
    required super.index,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selectedDate = ref.watch(calendarProvider.notifier).selectedDate;
    final isCompleted = habit.isCompletedForDate(selectedDate);

    final habitCard = Card(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        child: Row(
          children: [
            Expanded(
              child: Opacity(
                opacity: 0.6,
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
          ],
        ),
      ),
    );

    return GestureDetector(
      onTap: () => openHabitStatisticsPage(context),
      onLongPress: () => showOptions(context),
      child: Opacity(opacity: 0.6, child: habitCard),
    );
  }
}