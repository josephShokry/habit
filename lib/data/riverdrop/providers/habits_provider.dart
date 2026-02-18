import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:habit/core/utils/logger.dart';
import 'package:habit/data/models/day_progress.dart';
import 'package:habit/data/models/habit_model.dart';
import 'package:habit/data/repositories/habits_repository.dart';
import 'package:habit/data/riverdrop/providers/calendar_provider.dart';
import 'package:habit/data/riverdrop/providers/repositories_provider.dart';
import 'package:habit/core/utils/date_utils.dart';

class HabitsNotifier extends StateNotifier<List<Habit>> {
  // Configuration: Grace period hour (habits from yesterday are editable until this hour)
  final HabitsRepository _repository;

  final _completionController = StreamController<int>.broadcast();
  Stream<int> get completionEvents => _completionController.stream;

  HabitsNotifier(this._repository) : super([]) {
    _loadHabits();
  }

  void _loadHabits() {
    state = _repository.getAllHabits();
  }
  
  Future<void> addHabit(Habit habit) async {
    await _repository.addHabit(habit);
    logger.i("New_habit: new habit was added");
    _loadHabits();
  }

  void deleteHabitByKey(int key) {
    _repository.deleteByKey(key);
    _loadHabits();
  }

  Habit getHabitByKey(int key) {
    return state.firstWhere((habit) => habit.key == key);
  }

  bool toggleHabitCompletionState(int key, DateTime date) {
    final habit = getHabitByKey(key);
    int xpAmount;
    if (habit.isCompletedForDate(date)) {
      habit.uncompleteHabitForDate(date);
      xpAmount = -5;
    } else {
      habit.completeHabitForDate(date);
      xpAmount = 5;
    }
    
    updateHabit(key, habit);
    if(date.isActive()) {
      _completionController.add(xpAmount);
    }

    return true;
  }

  void updateHabit(int key, Habit habit) {
    _repository.updateHabit(key, habit);
    //TODO: do we actually need to reload all habits here?
    _loadHabits();
  }

  void archiveHabit(int key) {
    final habit = getHabitByKey(key);
    habit.archive();
    updateHabit(key, habit);
  }

  void unarchiveHabit(int key) {
    final habit = getHabitByKey(key);
    habit.unarchive();
    updateHabit(key, habit);
  }

  int countNumberOfMissedHabits(DateTime startDate, int numberOfPreviousDays){
    int total = 0;
    DateTime checkingDay = startDate;
    for(int i = 1; i <= numberOfPreviousDays; i++){
      checkingDay = checkingDay.subtract(Duration(days: 1));
      total += _countNumberOfMissedHabitsForDay(checkingDay);
    }
    return total;
  }
  
  int _countNumberOfMissedHabitsForDay(DateTime day) {
    int count = 0;
    for (final habit in state) {
      if (!habit.createdAt.isAfter(day) && !habit.isCompletedForDate(day)) {
        count++;
      }
    }
    return count;
  }

  @override
  void dispose() {
    _completionController.close();
    super.dispose();
  }
}

final habitsProvider = StateNotifierProvider<HabitsNotifier, List<Habit>>((ref) {
  final repository = ref.watch(habitsRepositoryProvider);
  return HabitsNotifier(repository);
});

// OPTIMIZATION 1: Use family provider to cache results per date
final selectedDateActiveHabitsProvider = Provider.family<List<Habit>, DateTime>((ref, date) {
  final allHabits = ref.watch(habitsProvider);
  return allHabits.where((habit) => habit.createdAt.isBeforeOrSame(date) && !habit.isArchived).toList();
});

final archivedHabitsProvider = Provider<List<Habit>>((ref) {
  final allHabits = ref.watch(habitsProvider);
  return allHabits.where((habit) => habit.isArchived).toList();
});

final currentSelectedDateHabitsProvider = Provider<List<Habit>>((ref) {
  final selectedDate = ref.watch(calendarProvider);
  return ref.watch(selectedDateActiveHabitsProvider(selectedDate));
});

final dayProgressFamilyProvider = Provider.family<DayProgress, DateTime>((ref, date) {
  final habits = ref.watch(selectedDateActiveHabitsProvider(date));
  return DayProgress.fromHabits(habits, date);
});

final dayProgressProvider = Provider<DayProgress>((ref) {
  final selectedDate = ref.watch(calendarProvider);
  return ref.watch(dayProgressFamilyProvider(selectedDate));
});