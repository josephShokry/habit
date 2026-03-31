import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:habit/data/models/habit/group_model.dart';
import 'package:habit/data/repositories/habits_repository.dart';
import 'package:habit/data/riverdrop/listeners/celebration_listeners.dart';
import 'package:habit/data/riverdrop/providers/group_provider.dart';
import 'package:habit/data/riverdrop/providers/habits_provider.dart';
import 'package:habit/data/riverdrop/providers/user_info_provider.dart';
import 'package:habit/ui/widgets/habit_day_selector_widget.dart';
import 'package:habit/ui/widgets/progress_card_widget.dart';
import 'package:habit/l10n/app_localizations.dart';
import 'package:habit/ui/widgets/habit_list_widget.dart';
import 'package:habit/core/utils/update_checker.dart';
import 'package:habit/ui/widgets/screens_header_widget.dart';

class GroupsScreen extends ConsumerStatefulWidget {

  const GroupsScreen({super.key});

  @override
  ConsumerState<GroupsScreen> createState() => _GroupsScreenState();
}

class _GroupsScreenState extends ConsumerState<GroupsScreen> {

  @override
  void initState() {
    super.initState();
    // UpdateChecker.check(context);
    final groupsNotifier = ref.read(groupsProvider.notifier);
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // CelebrationListeners.setupListeners(context, ref);
    final groupList = ref.watch(groupsProvider);

    return Scaffold(
      body: CustomScrollView(
        slivers: [
          // Modern App Bar with gradient
          ScreensHeaderWidget(
            ref: ref, 
            screenTitle: AppLocalizations.of(context)!.appTitle, 
            children: [ 
              HabitDaySelectorWidget(ref: ref),   
            ]     
          ),
          
          // Content
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(24, 0, 24, 24),
            sliver: SliverList(
              delegate: SliverChildBuilderDelegate(
                (context, index) {
                  final group = groupList[index];
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 2),
                    child: groupWidget(
                      group: group,
                      numberOfHabits: ref.watch(habitsProvider).where((habit) => habit.groupId == group.id).length,
                    ),
                  );
                },
              ),
            ),
          )
        ],
      ),
    );
  }
}


class groupWidget extends StatelessWidget {
  final Group group;
  final int numberOfHabits;

  const groupWidget({super.key, required this.group, required this.numberOfHabits});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.primaryContainer,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        children: [
          Text(
            group.name,
            style: Theme.of(context).textTheme.titleMedium,
          ),
          Text('number of habit of the group is: $numberOfHabits' )
        ],
      ),
    );
  }
}