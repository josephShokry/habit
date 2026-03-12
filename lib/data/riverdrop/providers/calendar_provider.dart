import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:habit/core/utils/date_utils.dart';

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
  }

  void goToNextDay() {
    final nextDate = state.add(Duration(days: 1));
    setSelectedDate(nextDate);
  }

  bool isToday() {
    return state.isSameDay(HDateTime.nowWithGrace);
  }

  void goToToday() {
    setSelectedDate(HDateTime.nowWithGrace);
  }
}

final calendarProvider = StateNotifierProvider<CalendarNotifier, DateTime>((ref) {
  return CalendarNotifier(HDateTime.nowWithGrace);
});