import 'package:hive/hive.dart';

part 'task_model.g.dart';

@HiveType(typeId: 0)
class Task extends HiveObject{
  @HiveField(0)
  String title;
  
  //TODO: this has performance issue as any operations is O(n) --- consider using HashSet, the issue is Hive does not support it natively
  @HiveField(1)
  final List<String> calendar;

  Task(this.title, {List<String>? calendar}) : calendar = calendar ?? [];

  void completeTaskForDate(String date) {
    if(isCompletedForDate(date)) return;

    calendar.add(date);
    save();
  }

  void uncompleteTaskForDate(String date) {
    calendar.remove(date);
    save();
  }

  bool isCompletedForDate(String date) {
    return calendar.contains(date);
  }

  @override
  String toString() {
    return 'Task{title: $title}';
  }

  Task copyWith({String? title}) {
    final newTask = Task(title ?? this.title);
    newTask.calendar.addAll(calendar);
    return newTask;
  }
}