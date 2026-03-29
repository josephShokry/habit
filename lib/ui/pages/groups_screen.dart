import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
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
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(24,24,24,8),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Progress Card
                  ProgressCardWidget(),

                  const SizedBox(height: 22),

                  // Section Header with Archive Toggle
                  // Row(
                  //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  //   children: [
                  //     Text(
                  //       _showArchived ? 'Archived' : AppLocalizations.of(context)!.habits,
                  //       style: Theme.of(context).textTheme.titleLarge,
                  //     ),
                  //     IconButton(
                  //       icon: Icon(
                  //         _showArchived ? Icons.list_rounded : Icons.archive_outlined,
                  //         color: Colors.grey[600],
                  //       ),
                  //       onPressed: () => setState(() => _showArchived = !_showArchived),
                  //     ),
                  //   ],
                  // ),
                ],
              ),
            ),
          ),

          // HabitListWidget(
          //   habitsListProvider: _showArchived
          //       ? archivedHabitsProvider
          //       : currentSelectedDateHabitsProvider,
          // ),
          Text("Groups will be here soon :)"),
        ],
      ),
    );
  }
}
