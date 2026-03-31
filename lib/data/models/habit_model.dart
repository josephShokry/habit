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

  @HiveField(3, defaultValue: false)
  bool isArchived;

  @HiveField(4)
  String? groupId;

  Habit(this.title, this.groupId, {List<DateTime>? completionDates, DateTime? createdAt, bool? isArchived}) : 
    completionDates = completionDates ?? [],
    createdAt = createdAt ?? DateTime.now().dateOnly,
    isArchived = isArchived ?? false;

    Habit._hive(
      this.title,
      List<DateTime>? completionDates,
      DateTime? createdAt,
      this.isArchived,
      String? groupId
    )   : completionDates = completionDates ?? [],
          createdAt = createdAt ?? DateTime.now().dateOnly,
          this.groupId = groupId;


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

  void archive() {
    isArchived = true;
  }

  void unarchive() {
    isArchived = false;
  }

  @override
  String toString() {
    return 'Habit{title: $title, createdAt: $createdAt, isArchived: $isArchived}';
  }

  Habit copyWith({String? title, bool? isArchived}) {
    final newHabit = Habit(title ?? this.title, groupId, createdAt: createdAt, isArchived: isArchived ?? this.isArchived);
    newHabit.completionDates.addAll(completionDates);
    return newHabit;
  }
}