import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:habit/data/models/habit_model.dart';
import 'package:habit/data/riverdrop/providers/habits_provider.dart';
import 'package:habit/ui/widgets/add_habit_dialog.dart';
import 'package:habit/l10n/app_localizations.dart';

class HabitOptionsMenu extends ConsumerWidget {
  final Habit habit;

  const HabitOptionsMenu({
    super.key,
    required this.habit,
  });

  bool get isArchived => habit.isArchived;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return SafeArea(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          ListTile(
            leading: const Icon(Icons.edit_outlined),
            title: Text(AppLocalizations.of(context)!.editHabit),
            onTap: () {
              Navigator.of(context).pop();
              showDialog(
                context: context,
                builder: (BuildContext dialogContext) => HabitInfoDialog.edit(habitToEdit: habit),
              );
            },
          ),
          if (!isArchived)
            ListTile(
              leading: const Icon(Icons.archive_outlined),
              title: Text("archive Habit"),
              // Text(AppLocalizations.of(context)!.archiveHabit),
              onTap: () {
                Navigator.of(context).pop();
                ref.read(habitsProvider.notifier).archiveHabit(habit.key);
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text('${habit.title} archived'),
                    action: SnackBarAction(
                      label: AppLocalizations.of(context)!.cancel,
                      onPressed: () => ref.read(habitsProvider.notifier).unarchiveHabit(habit.key),
                    ),
                    behavior: SnackBarBehavior.floating,
                    duration: const Duration(seconds: 2),
                  ),
                );
              },
            )
          else
            ListTile(
              leading: const Icon(Icons.unarchive_outlined),
              title: const Text('Unarchive'),
              onTap: () {
                Navigator.of(context).pop();
                ref.read(habitsProvider.notifier).unarchiveHabit(habit.key);
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text('${habit.title} unarchived'),
                    behavior: SnackBarBehavior.floating,
                    duration: const Duration(seconds: 1),
                  ),
                );
              },
            ),
          ListTile(
            leading: const Icon(Icons.delete_outline_rounded, color: Colors.red),
            title: Text(AppLocalizations.of(context)!.delete, style: const TextStyle(color: Colors.red)),
            onTap: () {
              Navigator.of(context).pop();
              showDialog(
                context: context,
                builder: (BuildContext dialogContext) {
                  return AlertDialog(
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                    title: Row(
                      children: [
                        Icon(Icons.warning_rounded, color: Colors.orange[700], size: 28),
                        const SizedBox(width: 12),
                        Text(AppLocalizations.of(dialogContext)!.deleteHabitConfirmationTitle),
                      ],
                    ),
                    content: Text(AppLocalizations.of(dialogContext)!.deleteHabitConfirmationMessage(habit.title)),
                    actions: [
                      TextButton(onPressed: () => Navigator.of(dialogContext).pop(), child: Text(AppLocalizations.of(dialogContext)!.cancel)),
                      FilledButton(
                        style: FilledButton.styleFrom(backgroundColor: Colors.red[700]),
                        onPressed: () {
                          Navigator.of(dialogContext).pop();
                          ref.read(habitsProvider.notifier).deleteHabitByKey(habit.key);
                          ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(AppLocalizations.of(context)!.habitDeleted(habit.title))));
                        },
                        child: Text(AppLocalizations.of(dialogContext)!.delete),
                      ),
                    ],
                  );
                },
              );
            },
          ),
        ],
      ),
    );
  }
}
