import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:habit/core/logger.dart';
import 'package:habit/utils/date_utils.dart';

class CalendarNotifier extends StateNotifier<DateTime> {
  CalendarNotifier(super.state);

  String get selectedDateAsKey => state.formateDateKey();
  DateTime get selectedDate => state;

  void setSelectedDate(DateTime date) {
    state = date.dateOnly;
  }

  void goToPreviousDay() {
    final previousDate = state.subtract(Duration(days: 1));
    setSelectedDate(previousDate);
    logger.d('Selected date changed to: $state');
  }

  void goToNextDay() {
    final nextDate = state.add(Duration(days: 1));
    setSelectedDate(nextDate);
    logger.d('Selected date changed to: $state');
  }

  bool isToday() {
    final now = DateTime.now();
    return state.isSameDay(now);
  }
}

final calendarProvider = StateNotifierProvider<CalendarNotifier, DateTime>((ref) {
  return CalendarNotifier(DateTime.now());
});