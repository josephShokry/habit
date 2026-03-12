extension HDateTime on DateTime {
  static const int gracePeriodHour = 6; // 6 AM

  String get monthName => _getMonthName(month);
  DateTime get dateOnly => DateTime(year, month, day);
  DateTime get getDateOnlyWithGrace => subtract(Duration(hours: gracePeriodHour)).dateOnly;
  static DateTime get today => DateTime.now().dateOnly;
  static DateTime get nowWithGrace => DateTime.now().getDateOnlyWithGrace;
  
  String formateDateKey() {
    final normalized = DateTime(year, month, day);
    return '${normalized.year}-${normalized.month.toString().padLeft(2, '0')}-${normalized.day.toString().padLeft(2, '0')}';
  }

  int daysInMonth() {
    return DateTime(year, month + 1, 0).day;
  }

  bool isBeforeOrSame(DateTime dateTime){
    return !isAfter(dateTime);
  }

  bool isActive() {
    Duration dif = difference(DateTime.now());
    Duration threshold = Duration(hours: -1 * gracePeriodHour, days: -1);
    return dif > threshold && dif < Duration.zero;
  }

  int countOfCheckPoints(DateTime end, {int checkpointHour = 6}) {
    // Find first checkpoint after lastCheck
    DateTime firstCheckpoint;
    if (hour < checkpointHour) {
      // Last check was before 6 AM, so first checkpoint is TODAY at 6 AM
      firstCheckpoint = DateTime(year, month, day, checkpointHour);
    } else {
      // Last check was after 6 AM, so first checkpoint is TOMORROW at 6 AM
      firstCheckpoint = DateTime(year, month, day + 1, checkpointHour);
    }
    
    // If first checkpoint is in the future, no checkpoints passed
    if (firstCheckpoint.isAfter(end)) {
      return 0;
    }
    
    // Count checkpoints: one every 24 hours from first checkpoint until end
    // TODO: can be optimized by counting the differences and simple math operations.
    int count = 0;
    DateTime currentCheckpoint = firstCheckpoint;
    
    while (currentCheckpoint.isBefore(end) || currentCheckpoint.isAtSameMomentAs(end)) {
      count++;
      currentCheckpoint = currentCheckpoint.add(const Duration(days: 1));
    }
    
    return count;
  }

  String _getMonthName(int month) {
    const months = [
      'January', 'February', 'March', 'April', 'May', 'June',
      'July', 'August', 'September', 'October', 'November', 'December'
    ];
    return months[month - 1];
  }

  bool isSameDay(DateTime date) {
    return year == date.year &&
           month == date.month &&
           day == date.day;
  }
}