import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:habit/core/logger.dart';
import 'package:habit/data/models/day_progress.dart';
import 'package:habit/data/models/habit_model.dart';
import 'package:habit/data/repositories/habits_repository.dart';
import 'package:habit/data/riverdrop/providers/calendar_provider.dart';
import 'package:habit/data/riverdrop/providers/repositories_provider.dart';
import 'package:habit/utils/date_utils.dart';

class HabitsNotifier extends StateNotifier<List<Habit>> {
  // Configuration: Grace period hour (habits from yesterday are editable until this hour)
  static const int gracePeriodHour = 6; // 6 AM
  final HabitsRepository _repository;

  final _completionController = StreamController<bool>.broadcast();
  Stream<bool> get completionEvents => _completionController.stream;

  HabitsNotifier(this._repository) : super([]) {
    _loadHabits();
  }

  void _loadHabits() {
    state = _repository.getAllHabits();
  }
  
  Future<void> addHabit(Habit habit) async {
    await _repository.addHabit(habit);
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
    if(!isActiveForDate(date)) return false;

    final habit = getHabitByKey(key);
    bool state;
    if (habit.isCompletedForDate(date)) {
      habit.uncompleteHabitForDate(date);
      state = false;
    } else {
      habit.completeHabitForDate(date);
      state = true;
    }
    
    updateHabit(key, habit);
    _completionController.add(state);
    return true;
  }

  void updateHabit(int key, Habit habit) {
    _repository.updateHabit(key, habit);
    //TODO: do we actually need to reload all habits here?
    _loadHabits();
  }

  bool isActiveForDate(DateTime date) {
    Duration dif = date.difference(DateTime.now());
    Duration threshold = Duration(hours: -1 * (gracePeriodHour), days: -1);
    if(dif > threshold && dif < Duration(hours: 0)) {
      return true;
    }

    return false;
  }

  int countNumberOfMissedHabits(DateTime startDate, int numberOfPreviousDays){
    int total = 0;
    DateTime checkingDay = startDate;
    for(int i = 1;i<=numberOfPreviousDays;i++){
      checkingDay = checkingDay.subtract(Duration(days: 1));
      total += _countNumberOfMissedHabitsForDay(checkingDay);
    }
    return total;
  }
  
  int _countNumberOfMissedHabitsForDay(DateTime day) {
    int count = 0;

    for (final habit in state) {
      bool old = !habit.createdAt.isAfter(day);
      bool notComp = !habit.isCompletedForDate(day);
      if (old && notComp) {
        count++;
      }
    }
    logger.i("number of missed habits for day: $day is: $count");
    return count;
  }
}

final habitsProvider = StateNotifierProvider<HabitsNotifier, List<Habit>>((ref) {
  final repository = ref.watch(habitsRepositoryProvider);
  return HabitsNotifier(repository);
});

final selectedDateHabitsProvider = Provider<List<Habit>>((ref) {
  final allHabits = ref.watch(habitsProvider);
  final selectedDate = ref.watch(calendarProvider);
  final selectedDateHabits = allHabits.where((habit) => habit.createdAt.isBeforeOrSame(selectedDate)).toList();
  return selectedDateHabits;
});

final dayProgressProvider = Provider<DayProgress>((ref) {
  final selectedDateHabits = ref.watch(selectedDateHabitsProvider);
  final selectedDate = ref.read(calendarProvider);
  return DayProgress.fromHabits(selectedDateHabits, selectedDate);
});