import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:habit/data/riverdrop/listeners/celebration_listeners.dart';
import 'package:habit/data/riverdrop/providers/calendar_provider.dart';
import 'package:habit/data/riverdrop/providers/habits_provider.dart';
import 'package:habit/data/riverdrop/providers/user_info_provider.dart';
import 'package:habit/ui/widgets/progress_card_widget.dart';
import 'package:habit/l10n/app_localizations.dart';
import 'package:habit/ui/widgets/habit_list_widget.dart';
import 'package:habit/core/utils/date_utils.dart';
import 'package:habit/core/utils/update_checker.dart';
import 'package:habit/ui/widgets/screens_header_widget.dart';

class HabitsPage extends ConsumerStatefulWidget {

  const HabitsPage({super.key});

  @override
  ConsumerState<HabitsPage> createState() => _HabitsPageState();
}

class _HabitsPageState extends ConsumerState<HabitsPage> {
  StreamSubscription<bool>? _habitCompletionSub;
  bool _showArchived = false;

  @override
  void initState() {
    super.initState();
    UpdateChecker.check(context);
    final habitsNotifier = ref.read(habitsProvider.notifier);
    final userNotifier = ref.read(userInfoProvider.notifier);
    _habitCompletionSub = habitsNotifier.completionEvents.listen((event) {
      if (event) {
        userNotifier.addXp(5);
      } else {
        userNotifier.addXp(-5);
      }
    });
  }

  @override
  void dispose() {
    _habitCompletionSub?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final date = ref.watch(calendarProvider);
    String fullDate = "${date.day} ${date.monthName}, ${date.year}";

    CelebrationListeners.setupListeners(context, ref);

    return Scaffold(
      body: CustomScrollView(
        slivers: [
          // Modern App Bar with gradient
          ScreensHeaderWidget(
            ref: ref, 
            screenTitle: AppLocalizations.of(context)!.appTitle, 
            children: [ 
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  IconButton(
                    icon: Icon(
                      Icons.chevron_left_rounded,
                      color: Colors.white70,
                    ),
                    onPressed: () => ref.read(calendarProvider.notifier).goToPreviousDay(),
                  ),
                  Text(
                    fullDate,
                    style: const TextStyle(
                      color: Colors.white70,
                      fontSize: 14,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                  Visibility(
                    visible: ref.read(calendarProvider).isBefore(HDateTime.today),
                    maintainSize: true,
                    maintainAnimation: true,
                    maintainState: true,
                    child: IconButton(
                      icon: const Icon(Icons.chevron_right_rounded, color: Colors.white70),
                      onPressed: () => ref.read(calendarProvider.notifier).goToNextDay(),
                    ),
                  ),
                ],
              ),   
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
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        _showArchived ? 'Archived' : AppLocalizations.of(context)!.habits,
                        style: Theme.of(context).textTheme.titleLarge,
                      ),
                      IconButton(
                        icon: Icon(
                          _showArchived ? Icons.list_rounded : Icons.archive_outlined,
                          color: Colors.grey[600],
                        ),
                        onPressed: () => setState(() => _showArchived = !_showArchived),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),

          HabitListWidget(
            habitsListProvider: _showArchived
                ? archivedHabitsProvider
                : currentSelectedDateHabitsProvider,
          ),
        ],
      ),
    );
  }
}
