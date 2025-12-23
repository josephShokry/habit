import 'package:flutter/material.dart';

class BarWidget extends StatelessWidget {
  const BarWidget({
    super.key,
    required this.currentValue,
    required this.maxValue,
    required this.barName,
    required this.color,
    required this.icon,
    required this.isDark,
  });

  final int currentValue;
  final int maxValue;
  final String barName;
  final bool isDark;
  final Color color;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(
              icon,
              size: 12,
              color: color,
            ),
            const SizedBox(width: 4),
            Text(
              "$currentValue/$maxValue $barName",
              style: TextStyle(
                fontSize: 11,
                color: Theme.of(context).colorScheme.onPrimaryContainer.withOpacity(0.8),
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
        const SizedBox(height: 4),
        Container(
          height: 6,
          decoration: BoxDecoration(
            color: isDark 
              ? Colors.white.withOpacity(0.1)
              : Colors.white.withOpacity(0.4),
            borderRadius: BorderRadius.circular(3),
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(3),
            child: LinearProgressIndicator(
              value: currentValue / maxValue,
              minHeight: 6,
              backgroundColor: Colors.transparent,
              valueColor: AlwaysStoppedAnimation<Color>(
                color,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
