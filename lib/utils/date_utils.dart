extension HDateTime on DateTime {

  String get monthName => _getMonthName(month);
  
  String formateDateKey() {
    final normalized = DateTime(year, month, day);
    return '${normalized.year}-${normalized.month.toString().padLeft(2, '0')}-${normalized.day.toString().padLeft(2, '0')}';
  }

  int daysInMonth() {
    return DateTime(year, month + 1, 0).day;
  }

  static DateTime parseDateKey(String dateKey) {
    final parts = dateKey.split('-');
    return DateTime(int.parse(parts[0]), int.parse(parts[1]), int.parse(parts[2]));
  }

  String _getMonthName(int month) {
    const months = [
      'January', 'February', 'March', 'April', 'May', 'June',
      'July', 'August', 'September', 'October', 'November', 'December'
    ];
    return months[month - 1];
  }
}