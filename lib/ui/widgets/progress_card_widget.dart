import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:habit/data/models/day_progress.dart';
import 'package:habit/data/models/user_info.dart';
import 'package:habit/data/riverdrop/providers/habits_provider.dart';
import 'package:habit/data/riverdrop/providers/user_info_provider.dart';
import 'package:habit/ui/widgets/bar_widget.dart';
import 'package:habit/l10n/app_localizations.dart';

class ProgressCardWidget extends ConsumerWidget {
  const ProgressCardWidget({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final DayProgress dayProgress = ref.watch(dayProgressProvider);
    final userXp = ref.watch(userInfoProvider.select((u) => u.xp));
    final userLevel = ref.watch(userInfoProvider.select((u) => u.level));
    final currentHp = ref.watch(userInfoProvider.select((u) => u.hp));
    final userCoins = ref.watch(userInfoProvider.select((u) => u.coins));
    final totalXpForLevel = ref.watch(userInfoProvider.select((u) => u.xpRequiredForNextLevel));

    final maxHp = UserInfo.maxHp;
    
    final isDark = Theme.of(context).brightness == Brightness.dark;
    
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Theme.of(context).colorScheme.primaryContainer,
            Theme.of(context).colorScheme.secondaryContainer,
          ],
        ),
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Theme.of(context).colorScheme.primary.withOpacity(0.15),
            blurRadius: 20,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Compact Header
          Row(
            children: [
              Expanded(
                child: Row(
                  children: [
                    Icon(
                      Icons.trending_up_rounded,
                      size: 18,
                      color: Theme.of(context).colorScheme.onPrimaryContainer,
                    ),
                    const SizedBox(width: 8),
                    Text(
                      AppLocalizations.of(context)!.todayProgress,
                      style: Theme.of(context).textTheme.titleSmall?.copyWith(
                        color: Theme.of(context).colorScheme.onPrimaryContainer,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
              // Compact circular progress
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: isDark 
                    ? Colors.white.withOpacity(0.1)
                    : Colors.white.withOpacity(0.5),
                  shape: BoxShape.circle,
                ),
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    SizedBox(
                      width: 36,
                      height: 36,
                      child: CircularProgressIndicator(
                        value: dayProgress.progress,
                        strokeWidth: 3,
                        backgroundColor: Colors.transparent,
                        valueColor: AlwaysStoppedAnimation<Color>(
                          Theme.of(context).colorScheme.onPrimaryContainer,
                        ),
                      ),
                    ),
                    Text(
                      "${(dayProgress.progress * 100).toInt()}%",
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                        color: Theme.of(context).colorScheme.onPrimaryContainer,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          // HP and XP Bars
          BarWidget(
            currentValue: currentHp, 
            maxValue: maxHp, 
            barName: AppLocalizations.of(context)!.hp, 
            color: Colors.red.shade400, 
            icon: Icons.favorite_rounded, 
            isDark: isDark
          ),
          const SizedBox(height: 12),
          
          BarWidget(
            currentValue: userXp, 
            maxValue: totalXpForLevel, 
            barName: AppLocalizations.of(context)!.xp, 
            color: Colors.amber.shade400, 
            icon: Icons.stars_rounded, 
            isDark: isDark
          ),
          const SizedBox(height: 12),
          
          // Compact Info Row
          Row(
            children: [
              // Habits count
              Icon(
                Icons.check_circle_outline_rounded,
                size: 14,
                color: Theme.of(context).colorScheme.onPrimaryContainer.withOpacity(0.7),
              ),
              const SizedBox(width: 4),
              Text(
                AppLocalizations.of(context)!.habitsSummary(dayProgress.completedCount, dayProgress.totalCount),
                style: TextStyle(
                  fontSize: 12,
                  color: Theme.of(context).colorScheme.onPrimaryContainer.withOpacity(0.8),
                  fontWeight: FontWeight.w500,
                ),
              ),
              const Spacer(),
              // Coins badge
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: isDark 
                    ? Colors.white.withOpacity(0.15)
                    : Colors.white.withOpacity(0.6),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.monetization_on_rounded,
                      size: 14,
                      color: Colors.amber.shade700,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      userCoins.toString(),
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                        color: Theme.of(context).colorScheme.onPrimaryContainer,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              // Level badge
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: isDark 
                    ? Colors.white.withOpacity(0.15)
                    : Colors.white.withOpacity(0.6),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.emoji_events_rounded,
                      size: 14,
                      color: Theme.of(context).colorScheme.onPrimaryContainer,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      AppLocalizations.of(context)!.levelShort(userLevel),
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                        color: Theme.of(context).colorScheme.onPrimaryContainer,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}