extension HDateTime on DateTime {

  String get monthName => _getMonthName(month);
  DateTime get dateOnly => DateTime(year, month, day);
  static DateTime get today => DateTime.now().dateOnly;
  
  String formateDateKey() {
    final normalized = DateTime(year, month, day);
    return '${normalized.year}-${normalized.month.toString().padLeft(2, '0')}-${normalized.day.toString().padLeft(2, '0')}';
  }

  int daysInMonth() {
    return DateTime(year, month + 1, 0).day;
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