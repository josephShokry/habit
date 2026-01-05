import 'package:flutter/material.dart';

extension HabitTextStyle on TextTheme {
  TextStyle habitTitle({required bool isCompleted, required BuildContext context}) {
    return titleMedium!.copyWith(
      decoration: isCompleted ? TextDecoration.lineThrough : TextDecoration.none,
      color: isCompleted
          ? Colors.grey
          : Theme.of(context).colorScheme.onSurface,
    );
  }
}
