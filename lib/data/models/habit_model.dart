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

  @HiveField(3, defaultValue: true)
  bool isActive;

  Habit(this.title, {List<DateTime>? completionDates, DateTime? createdAt, bool? isActive}) : 
    completionDates = completionDates ?? [],
    createdAt = createdAt ?? DateTime.now().dateOnly,
    isActive = isActive ?? true;

    Habit._hive(
      this.title,
      List<DateTime>? completionDates,
      DateTime? createdAt,
      this.isActive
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

  void activate() {
    isActive = true;
  }

  void deactivate() {
    isActive = false;
  }

  @override
  String toString() {
    return 'Habit{title: $title, createdAt: $createdAt, isActive: $isActive}';
  }

  Habit copyWith({String? title, bool? isActive}) {
    final newHabit = Habit(title ?? this.title, createdAt: createdAt, isActive: isActive ?? this.isActive);
    newHabit.completionDates.addAll(completionDates);
    return newHabit;
  }
}