import 'package:flutter/material.dart';

typedef NotificationToastData = ({
  Icon icon,
  int value,
  String type,
});

class HeaderNotificationToast extends StatelessWidget {
  final NotificationToastData notificationToastData;

  const HeaderNotificationToast({super.key, required this.notificationToastData});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final isDark = theme.brightness == Brightness.dark;

    return Material(
      color: Colors.transparent,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              colorScheme.primaryContainer,
              colorScheme.secondaryContainer,
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(24),
          boxShadow: [
            BoxShadow(
              color: colorScheme.primary.withValues(alpha: 0.4),
              blurRadius: 12,
              offset: const Offset(0, 4),
            ),
          ],
          border: Border.all(
            color: colorScheme.primary.withValues(alpha: 0.3),
            width: 1,
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              padding: const EdgeInsets.all(4),
              decoration: BoxDecoration(
                color: isDark
                    ? Colors.white.withValues(alpha: 0.15)
                    : Colors.white.withValues(alpha: 0.5),
                shape: BoxShape.circle,
              ),
              child: notificationToastData.icon
            ),
            const SizedBox(width: 8),
            Text(
              notificationToastData.value > 0? "+${notificationToastData.value}" : "${notificationToastData.value}",
              style: theme.textTheme.labelLarge?.copyWith(
                color: colorScheme.onPrimaryContainer,
                fontWeight: FontWeight.w900,
                fontSize: 15,
                letterSpacing: 0.5,
              ),
            ),
            const SizedBox(width: 4),
            Text(
              notificationToastData.type,
              style: theme.textTheme.labelMedium?.copyWith(
                color: colorScheme.onPrimaryContainer.withValues(alpha: 0.75),
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class CoinNotificationToast extends HeaderNotificationToast {
  final int value;
  CoinNotificationToast({super.key, required this.value})
  :super(
    notificationToastData: (
      icon: Icon(
        Icons.monetization_on_rounded,
        color: Colors.amber.shade700,
        size: 18,
      ),
      value: value,
      type: "Coins",
    )
  );
}

class XpNotificationToast extends HeaderNotificationToast {
  final int value;
  XpNotificationToast({super.key, required this.value})
  :super(
    notificationToastData: (
      icon: Icon(
        Icons.stars_rounded,
        color: Colors.amber.shade400, 
        size: 18,
      ),
      value: value,
      type: "XP",
    )
  );
}