import 'package:hive/hive.dart';

part 'task_model.g.dart';

@HiveType(typeId: 0)
class Task extends HiveObject{
  @HiveField(0)
  String title;

  Task(this.title);

  @override
  String toString() {
    return 'Task{title: $title}';
  }

  Task copyWith({required String title}) {
    return Task(title);
  }
}