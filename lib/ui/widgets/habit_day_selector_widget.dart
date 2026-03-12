import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:habit/core/utils/date_utils.dart';
import 'package:habit/data/riverdrop/providers/calendar_provider.dart';

class HabitDaySelectorWidget extends StatelessWidget {
  final WidgetRef ref;

  const HabitDaySelectorWidget({
    super.key,
    required this.ref,
  });

  @override
  Widget build(BuildContext context) {
    final date = ref.watch(calendarProvider);
    final isToday = !date.isBefore(HDateTime.today);
    String fullDate = "${date.day} ${date.monthName}, ${date.year}";

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // Previous day
          InkWell(
            onTap: () => ref.read(calendarProvider.notifier).goToPreviousDay(),
            borderRadius: BorderRadius.circular(8),
            child: Padding(
              padding: const EdgeInsets.all(6),
              child: Icon(
                Icons.chevron_left_rounded,
                color: Colors.white70,
                size: 20,
              ),
            ),
          ),

          const SizedBox(width: 4),

          // Date button (centered and expandable)
          Flexible(
            child: TextButton(
              onPressed: () async {
                final selectedDate = await showDatePicker(
                  context: context,
                  initialDate: date,
                  firstDate: DateTime(2000),
                  lastDate: DateTime(2101),
                  builder: (context, child) {
                    return Theme(
                      data: Theme.of(context).copyWith(
                        colorScheme: Theme.of(context).colorScheme.copyWith(
                          primary: Theme.of(context).colorScheme.primary,
                        ),
                      ),
                      child: child!,
                    );
                  },
                );
                if (selectedDate != null && selectedDate != date && selectedDate.isBefore(HDateTime.today.add(Duration(days: 1)))) {
                  ref.read(calendarProvider.notifier).setSelectedDate(selectedDate);
                }
              },
              style: TextButton.styleFrom(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                minimumSize: Size.zero,
                tapTargetSize: MaterialTapTargetSize.shrinkWrap,
              ),
              child: Text(
                fullDate,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                  letterSpacing: 0.2,
                ),
              ),
            ),
          ),

          const SizedBox(width: 4),

          // Next day - always maintain space
          Visibility(
            visible: !isToday,
            maintainSize: true,
            maintainAnimation: true,
            maintainState: true,
            child: InkWell(
              onTap: () => ref.read(calendarProvider.notifier).goToNextDay(),
              borderRadius: BorderRadius.circular(8),
              child: Padding(
                padding: const EdgeInsets.all(2),
                child: Icon(
                  Icons.chevron_right_rounded,
                  color: Colors.white70,
                  size: 20,
                ),
              ),
            ),
          ),

          // Go to today (double chevron) - always maintain space
          Visibility(
            visible: !isToday,
            maintainSize: true,
            maintainAnimation: true,
            maintainState: true,
            child: InkWell(
              onTap: () => ref.read(calendarProvider.notifier).goToToday(),
              borderRadius: BorderRadius.circular(8),
              child: Padding(
                padding: const EdgeInsets.all(6),
                child: Icon(
                  Icons.keyboard_double_arrow_right_rounded,
                  color: Colors.white70,
                  size: 20,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}