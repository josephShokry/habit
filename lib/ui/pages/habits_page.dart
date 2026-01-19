import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:habit/data/riverdrop/listeners/celebration_listeners.dart';
import 'package:habit/data/riverdrop/providers/calendar_provider.dart';
import 'package:habit/data/riverdrop/providers/habits_provider.dart';
import 'package:habit/data/riverdrop/providers/user_info_provider.dart';
import 'package:habit/data/riverdrop/providers/user_settings_provider.dart';
import 'package:habit/ui/widgets/add_habit_dialog.dart';
import 'package:habit/ui/widgets/progress_card_widget.dart';
import 'package:habit/l10n/app_localizations.dart';
import 'package:habit/ui/widgets/habit_list_widget.dart';
import 'package:habit/utils/date_utils.dart';
import 'package:habit/utils/update_checker.dart';

class HabitsPage extends ConsumerStatefulWidget {

  const HabitsPage({super.key});

  void _showAddHabitDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext dialogContext) => const HabitInfoDialog(),
    );
  }

  @override
  ConsumerState<HabitsPage> createState() => _HabitsPageState();
}

class _HabitsPageState extends ConsumerState<HabitsPage> {
  StreamSubscription<bool>? _habitCompletionSub;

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
          SliverAppBar(
            expandedHeight: 140,
            floating: false,
            pinned: true,
            backgroundColor: Theme.of(context).scaffoldBackgroundColor,
            flexibleSpace: LayoutBuilder(
              builder: (context, constraints) {
                // Calculate if the app bar is collapsed
                final isCollapsed = constraints.biggest.height <= kToolbarHeight + MediaQuery.of(context).padding.top;
                
                return FlexibleSpaceBar(
                  title: isCollapsed
                    ? Text(
                        AppLocalizations.of(context)!.appTitle,
                        style: Theme.of(context).textTheme.titleLarge
                      )
                    : null,
                  titlePadding: const EdgeInsets.only(left: 16, bottom: 16),
                  background: Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: Theme.of(context).brightness == Brightness.dark
                            ? [
                                const Color(0xFF1E293B),
                                const Color(0xFF334155),
                              ]
                            : [
                                Theme.of(context).colorScheme.primary,
                                Theme.of(context).colorScheme.secondary,
                              ],
                      ),
                    ),
                    child: SafeArea(
                      child: Padding(
                        padding: const EdgeInsets.fromLTRB(24, 20, 24, 5),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  AppLocalizations.of(context)!.appTitle,
                                  style: Theme.of(context).textTheme.displayLarge?.copyWith(
                                    color: Colors.white,
                                  ),
                                ),
                                IconButton(
                                  icon: Icon(
                                    Theme.of(context).brightness == Brightness.dark
                                        ? Icons.light_mode_rounded
                                        : Icons.dark_mode_rounded,
                                    color: Colors.white,
                                  ),
                                  onPressed: ref.read(userSettingsNotifierProvider.notifier).toggleTheme,
                                ),
                              ],
                            ),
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
                          ],
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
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

                  // Section Header
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        AppLocalizations.of(context)!.habits,
                        style: Theme.of(context).textTheme.titleLarge,
                      ),
                      TextButton.icon(
                        onPressed: () => widget._showAddHabitDialog(context),
                        icon: const Icon(Icons.add_rounded, size: 20),
                        label: Text(AppLocalizations.of(context)!.addHabit),
                      ),
                      TextButton.icon(
                        onPressed: () => ref.read(userInfoProvider.notifier).addCoins(5),
                        icon: const Icon(Icons.add_rounded, size: 20),
                        label: Text("add coins"),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),

          // Habit List
          HabitListWidget(),
        ],
      ),
    );
  }
}