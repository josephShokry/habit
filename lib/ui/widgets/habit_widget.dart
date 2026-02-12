import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:habit/data/models/habit_model.dart';
import 'package:habit/ui/pages/habit_statistics_page.dart';
import 'package:habit/ui/widgets/active_habit_widget.dart';
import 'package:habit/ui/widgets/archived_habit_widget.dart';
import 'package:habit/ui/widgets/habit_options_menu.dart';

class HabitWidget extends StatelessWidget {
  final Habit habit;
  final int index;

  const HabitWidget({
    super.key,
    required this.habit,
    required this.index,
  });

  @override
  Widget build(BuildContext context) {
    if (habit.isArchived) {
      return ArchivedHabitWidget(habit: habit, index: index);
    }
    return ActiveHabitWidget(habit: habit, index: index);
  }
}

abstract class AbstractHabitWidget extends ConsumerWidget {
  final Habit habit;
  final int index;

  const AbstractHabitWidget({
    super.key,
    required this.habit,
    required this.index,
  });

  void openHabitStatisticsPage(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => HabitStatisticsPage(habit: habit),
      )
    );
  }

  void showOptions(BuildContext context) {
    showModalBottomSheet(
      context: context,
      builder: (BuildContext sheetContext) {
        return HabitOptionsMenu(habit: habit);
      }
    );
  }
}