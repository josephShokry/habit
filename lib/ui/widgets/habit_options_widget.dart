import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:habit/data/models/habit_model.dart';
import 'package:habit/data/riverdrop/providers/habits_provider.dart';
import 'package:habit/ui/widgets/add_habit_dialog.dart';
import 'package:habit/l10n/app_localizations.dart';

class HabitOptionsWidget extends ConsumerWidget {
  final Habit habit;

  const HabitOptionsWidget({
    super.key,
    required this.habit,
  });

  void _showEditHabitDialog(BuildContext context, Habit habitToEdit) {
    showDialog(
      context: context,
      builder: (BuildContext dialogContext) => HabitInfoDialog.edit(habitToEdit: habitToEdit),
    );
  }

  void _showDeleteConfirmation(BuildContext context, WidgetRef ref) {
    showDialog(
      context: context,
      builder: (BuildContext dialogContext) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          title: Row(
            children: [
              Icon(
                Icons.warning_rounded,
                color: Colors.orange[700],
                size: 28,
              ),
              const SizedBox(width: 12),
              Text(AppLocalizations.of(dialogContext)!.deleteHabitConfirmationTitle),
            ],
          ),
          content: Text(
            AppLocalizations.of(dialogContext)!.deleteHabitConfirmationMessage(habit.title),
            style: const TextStyle(fontSize: 15),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(dialogContext).pop(),
              child: Text(AppLocalizations.of(dialogContext)!.cancel),
            ),
            FilledButton(
              style: FilledButton.styleFrom(
                backgroundColor: Colors.red[700],
              ),
              onPressed: () {
                // Close dialog
                Navigator.of(dialogContext).pop();
                
                // Delete the habit entry
                ref.read(habitsProvider.notifier).deleteHabitByKey(habit.key);
                
                // Show feedback
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(AppLocalizations.of(context)!.habitDeleted(habit.title)),
                    behavior: SnackBarBehavior.floating,
                    duration: const Duration(seconds: 3),
                  ),
                );
              },
              child: Text(AppLocalizations.of(dialogContext)!.delete),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Row(
      children: [
        IconButton(
          icon: Icon(
            Icons.edit_outlined,
            color: Colors.grey[600],
            size: 22,
          ),
          onPressed: () => _showEditHabitDialog(context, ref.read(habitsProvider.notifier).getHabitByKey(habit.key)),
          tooltip: AppLocalizations.of(context)!.editHabit,
        ),
        IconButton(
          icon: Icon(
            Icons.delete_outline_rounded,
            color: Colors.grey[600],
            size: 22,
          ),
          onPressed: () => _showDeleteConfirmation(context, ref),
          tooltip: AppLocalizations.of(context)!.delete,
        ),
      ],
    );
  }
}