import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:habit/data/models/habit_model.dart';
import 'package:habit/ui/widgets/habit_widget.dart';

class HabitListWidget extends ConsumerWidget {
  final ProviderListenable<List<Habit>> habitsListProvider;

  const HabitListWidget({
    super.key,
    required this.habitsListProvider,
  });
  
  @override
  Widget build(BuildContext context, ref) {
    final habitsList = ref.watch(habitsListProvider);
    
    if (habitsList.isEmpty) {
      return SliverToBoxAdapter(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 40, horizontal: 24),
          child: Center(
            child: Text(
              'No habits yet',
              style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                color: Colors.grey[600],
              ),
            ),
          ),
        ),
      );
    }

    return SliverPadding(
      padding: const EdgeInsets.fromLTRB(24, 0, 24, 24),
      sliver: SliverList(
        delegate: SliverChildBuilderDelegate(
          (context, index) {
            final habit = habitsList[index];
            return Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: HabitWidget(
                habit: habit,
                index: index,
              ),
            );
          },
          childCount: habitsList.length,
        ),
      ),
    );
  }
}