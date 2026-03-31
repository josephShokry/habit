import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:habit/data/models/habit_model.dart';
import 'package:habit/data/riverdrop/providers/group_provider.dart';
import 'package:habit/data/riverdrop/providers/habits_provider.dart';
import 'package:habit/l10n/app_localizations.dart';

class HabitInfoDialog extends ConsumerStatefulWidget {
  final Habit? habitToEdit;

  const HabitInfoDialog({super.key}) : habitToEdit = null;
  const HabitInfoDialog.edit({super.key, required this.habitToEdit});

  @override
  ConsumerState<HabitInfoDialog> createState() => _AddHabitDialogState();
}

class _AddHabitDialogState extends ConsumerState<HabitInfoDialog> {
  final TextEditingController _habitController = TextEditingController();
  
  bool get _isEditMode => widget.habitToEdit != null;

  @override
  void initState() {
    super.initState();
    if (widget.habitToEdit != null) {
      _habitController.text = widget.habitToEdit!.title;
    }
  }

  @override
  void dispose() {
    _habitController.dispose();
    super.dispose();
  }

  Future<void> _handleSaveHabit() async {
    if (_habitController.text.trim().isEmpty) {
      return;
    }
    
    if(_isEditMode){
      final updatedHabit = widget.habitToEdit!.copyWith(title: _habitController.text.trim());
      ref.read(habitsProvider.notifier).updateHabit(widget.habitToEdit!.key, updatedHabit);
    }
    else{
      String defaultGroupId = await ref.read(groupsProvider.notifier).getDefaultGroupId();
      ref.read(habitsProvider.notifier).addHabit(Habit(_habitController.text.trim(), defaultGroupId));
    }

    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
      ),
      title: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.primaryContainer,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(
              _isEditMode
              ? Icons.edit_note_rounded
              : Icons.add_task_rounded,
              color: Theme.of(context).colorScheme.primary,
            ),
          ),
          const SizedBox(width: 12),
          Text(_isEditMode ? AppLocalizations.of(context)!.editHabit : AppLocalizations.of(context)!.newHabit),
        ],
      ),
      content: TextField(
        controller: _habitController,
        autofocus: true,
        maxLength: 40,
        decoration: InputDecoration(
          hintText: AppLocalizations.of(context)!.enterHabitTitle,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          filled: true,
          fillColor: Theme.of(context).colorScheme.surfaceContainerHighest.withAlpha(77),
        ),
        onSubmitted: (_) => _handleSaveHabit(),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text(AppLocalizations.of(context)!.cancel),
        ),
        FilledButton(
          onPressed: _handleSaveHabit,
          child: Text(_isEditMode ? AppLocalizations.of(context)!.save : AppLocalizations.of(context)!.add),
        ),
      ],
    );
  }
}