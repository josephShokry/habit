import 'package:hive_flutter/hive_flutter.dart';
import 'package:tasky/data/models/task_entry_model.dart';
import 'package:tasky/data/models/task_model.dart';

class CalendarRepository {
  static const String _boxName = 'calendar_box';
  
  Box<Map> get _box => Hive.box<Map>(_boxName);

  Future<void> saveTaskEntriesForDate(DateTime date, List<TaskEntry> taskEntries) async {
    final key = _formatDateKey(date);
    
    final taskEntriesMap = taskEntries.map((entry) => {
      'title': entry.task.title,
      'isCompleted': entry.isCompleted,
    }).toList();

    await _box.put(key, {'tasks': taskEntriesMap});
  }

  List<TaskEntry> getTaskEntriesForDate(DateTime date) {
    final key = _formatDateKey(date);
    final data = _box.get(key);
    
    if (data == null) return [];
    
    final taskEntriesList = data['tasks'] as List;
    return taskEntriesList.map((taskEntryMap) {
      return TaskEntry(
        Task(
          taskEntryMap['title'] as String,
        ),
        isCompleted: taskEntryMap['isCompleted'] as bool,
      );
    }).toList();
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

  DateTime _parseDateKey(String key) {
    final parts = key.split('-');
    return DateTime(
      int.parse(parts[0]),
      int.parse(parts[1]),
      int.parse(parts[2]),
    );
  }
}