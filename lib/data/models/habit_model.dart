import 'package:hive/hive.dart';
import 'package:habit/core/utils/date_utils.dart';

part 'habit_model.g.dart';

@HiveType(typeId: 0)
class Habit extends HiveObject{
  @HiveField(0)
  String title;
  
  //TODO: this has performance issue as any operations is O(n) --- consider using HashSet, the issue is Hive does not support it natively
  @HiveField(1)
  final List<DateTime> completionDates;

  @HiveField(2)
  final DateTime createdAt;

  Habit(this.title, {List<DateTime>? completionDates, DateTime? createdAt}) : 
    completionDates = completionDates ?? [],
    createdAt = createdAt ?? DateTime.now().dateOnly;

    Habit._hive(
      this.title,
      List<DateTime>? completionDates,
      DateTime? createdAt,
    )   : completionDates = completionDates ?? [],
          createdAt = createdAt ?? DateTime.now().dateOnly;


  void completeHabitForDate(DateTime date) {
    if(isCompletedForDate(date)) return;

    completionDates.add(date.dateOnly);
  }

  void uncompleteHabitForDate(DateTime date) {
    completionDates.remove(date.dateOnly);
  }

  bool isCompletedForDate(DateTime date) {
    return completionDates.contains(date.dateOnly);
  }

  @override
  String toString() {
    return 'Habit{title: $title, createdAt: $createdAt}';
  }

  Habit copyWith({String? title}) {
    final newHabit = Habit(title ?? this.title, createdAt: createdAt);
    newHabit.completionDates.addAll(completionDates);
    return newHabit;
  }
}