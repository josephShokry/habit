import 'package:hive/hive.dart';
import 'package:tasky/utils/date_utils.dart';

part 'task_model.g.dart';

@HiveType(typeId: 0)
class Task extends HiveObject{
  @HiveField(0)
  String title;
  
  //TODO: this has performance issue as any operations is O(n) --- consider using HashSet, the issue is Hive does not support it natively
  @HiveField(1)
  final List<DateTime> completionDates;

  Task(this.title, {List<DateTime>? completionDates}) : completionDates = completionDates ?? [];

  void completeTaskForDate(DateTime date) {
    if(isCompletedForDate(date)) return;

    completionDates.add(date.dateOnly);
  }

  void uncompleteTaskForDate(DateTime date) {
    completionDates.remove(date.dateOnly);
  }

  bool isCompletedForDate(DateTime date) {
    return completionDates.contains(date.dateOnly);
  }

  @override
  String toString() {
    return 'Task{title: $title}';
  }

  Task copyWith({String? title}) {
    final newTask = Task(title ?? this.title);
    newTask.completionDates.addAll(completionDates);
    return newTask;
  }
}