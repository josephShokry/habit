import 'package:hive_flutter/hive_flutter.dart';
import 'package:tasky/data/models/task_entry_model.dart';
import 'package:tasky/data/models/task_model.dart';

class CalendarRepository {
  static const String _boxName = 'calendar_box';
  
  Box<Map> get _box => Hive.box<Map>(_boxName);

  Future<void> saveTasksForDate(DateTime date, List<TaskEntry> taskEntries) async {
    final key = _formatDateKey(date);
    
    final tasksMap = taskEntries.map((entry) => {
      'title': entry.task.title,
      'isCompleted': entry.isCompleted,
    }).toList();

    await _box.put(key, {'tasks': tasksMap});
  }

  List<TaskEntry> getTasksForDate(DateTime date) {
    final key = _formatDateKey(date);
    final data = _box.get(key);
    
    if (data == null) return [];
    
    final tasksList = data['tasks'] as List;
    return tasksList.map((taskMap) {
      return TaskEntry(
        Task(
          taskMap['title'] as String,
        ),
        isCompleted: taskMap['isCompleted'] as bool,
      );
    }).toList();
  }

  Map<DateTime, List<TaskEntry>> getAllTasks() {
    final Map<DateTime, List<TaskEntry>> allTasks = {};
    
    for (var key in _box.keys) {
      final date = _parseDateKey(key as String);
      allTasks[date] = getTasksForDate(date);
    }
    
    return allTasks;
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