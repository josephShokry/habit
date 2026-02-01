import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:habit/data/riverdrop/providers/habits_provider.dart';
import 'package:habit/ui/widgets/habit_widget.dart';

class HabitListWidget extends ConsumerWidget {
  const HabitListWidget({super.key});
  
  @override
  Widget build(BuildContext context, ref) {
    final todayHabits = ref.watch(currentSelectedDateHabitsProvider);
    
    return SliverPadding(
      padding: const EdgeInsets.fromLTRB(24, 0, 24, 24),
      sliver: SliverList(
        delegate: SliverChildBuilderDelegate(
          (context, index) {
            return Padding(
              padding: const EdgeInsets.only(bottom: 2),
              child: HabitWidget(
                habit: todayHabits[index], 
                index: index,
              ),
            );
          },
          childCount: todayHabits.length,
        ),
      ),
    );
  }
}