import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:tasky/utils/date_utils.dart';

class CalendarNotifier extends StateNotifier<String> {
  CalendarNotifier(super.state);

  String get selectedDate => state;

  void setSelectedDate(DateTime date) {
    state = DateUtils.formateDateKey(date);
  }
}

final calendarProvider = StateNotifierProvider<CalendarNotifier, String>((ref) {
  return CalendarNotifier(DateUtils.formateDateKey(DateTime.now()));
});