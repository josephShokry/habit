import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:tasky/core/logger.dart';
import 'package:tasky/utils/date_utils.dart';

class CalendarNotifier extends StateNotifier<String> {
  CalendarNotifier(super.state);

  String get selectedDate => state;
  DateTime get selectedDateTime => HDateTime.parseDateKey(state);

  void setSelectedDate(DateTime date) {
    state = date.formateDateKey();
  }

  void goToPreviousDay() {
    final currentDate = HDateTime.parseDateKey(state);
    final previousDate = currentDate.subtract(Duration(days: 1));
    setSelectedDate(previousDate);
    logger.d('Selected date changed to: $state');
  }

  void goToNextDay() {
    final currentDate = HDateTime.parseDateKey(state);
    final nextDate = currentDate.add(Duration(days: 1));
    setSelectedDate(nextDate);
    logger.d('Selected date changed to: $state');
  }
}

final calendarProvider = StateNotifierProvider<CalendarNotifier, String>((ref) {
  return CalendarNotifier(DateTime.now().formateDateKey());
});