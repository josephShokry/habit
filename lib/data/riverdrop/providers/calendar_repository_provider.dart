import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:tasky/data/repositories/caldendar_repository.dart';

final calendarRepositoryProvider = Provider<CalendarRepository>((ref) {
  return CalendarRepository();
});