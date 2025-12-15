import 'package:hive_flutter/hive_flutter.dart';
import 'package:tasky/data/models/task_entry_model.dart';
import 'package:tasky/data/models/task_model.dart';

class CalendarRepository {
  static const String _boxName = 'calendar_box';
  
  Box<List> get _box => Hive.box<List>(_boxName);

  Future<void> saveTaskEntriesForDate(DateTime date, List<TaskEntry> taskEntries) async {
    final key = _formatDateKey(date);
    await _box.put(key, taskEntries);
  }

  List<TaskEntry> getTaskEntriesForDate(DateTime date) {
    final key = _formatDateKey(date);
    final list = _box.get(key);

    if (list == null) return [];

    return list.cast<TaskEntry>();
  }

  Map<DateTime, List<TaskEntry>> getAllTaskEntries() {
    final Map<DateTime, List<TaskEntry>> allTaskEntries = {};
    
    for (var key in _box.keys) {
      final date = _parseDateKey(key as String);
      allTaskEntries[date] = getTaskEntriesForDate(date);
    }
    
    return allTaskEntries;
  }

  String _formatDateKey(DateTime date) {
    final normalized = DateTime(date.year, date.month, date.day);
    return '${normalized.year}-${normalized.month.toString().padLeft(2, '0')}-${normalized.day.toString().padLeft(2, '0')}';
  }
  
  bool isDayInitialized(DateTime date) {
    final key = _formatDateKey(date);
    return _box.containsKey(key);
  }
  
  Future<void> initializeToday(List<Task> tasks) async {
    return _initializeDay(DateTime.now(), tasks);
  }

  Future<void> _initializeDay(DateTime date, List<Task> taskTemplates) async {
    final key = _formatDateKey(date);
    
    if (_box.containsKey(key)) return;
    
    final entries = taskTemplates
        .map((task) => TaskEntry(task.key, task.title))
        .toList();
    
    saveTaskEntriesForDate(date, entries);
  }

  DateTime _parseDateKey(String key) {
    final parts = key.split('-');
    return DateTime(
      int.parse(parts[0]),
      int.parse(parts[1]),
      int.parse(parts[2]),
    );
  }
}