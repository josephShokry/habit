// lib/providers/tasks_provider.dart
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:tasky/data/models/task_entry_model.dart';
import 'package:tasky/data/models/task_model.dart';
import 'package:tasky/data/states/task_entry_state.dart';

// This is your "brain" - it knows how to manage tasks
class TaskEntriesNotifier extends Notifier<TaskEntriesState> {
  
  // Initial state
  @override
  TaskEntriesState build() {
    return TaskEntriesState.initial();
  }

  // Add a new task
  void addTask(String title) {
    final newTask = TaskEntry(Task(title));
    
    // Create new state with added task
    state = state.copyWith(
      taskEntries: [...state.taskEntries, newTask],
    );
  }

  // Toggle task completion
  void toggleTask(int index) {
  final updatedTasks = List<TaskEntry>.from(state.taskEntries);
  
  // Create a NEW TaskEntry object with toggled completion
  updatedTasks[index] = updatedTasks[index].copyWith(
    isCompleted: !updatedTasks[index].isCompleted,
  );
  
  state = state.copyWith(taskEntries: updatedTasks);
}

  // Delete a task
  void deleteTask(int index) {
    final updatedTasks = [...state.taskEntries];
    updatedTasks.removeAt(index);
    
    state = state.copyWith(taskEntries: updatedTasks);
  }

  // Clear completed tasks
  void clearCompleted() {
    final activeTasks = state.taskEntries.where((t) => !t.isCompleted).toList();
    state = state.copyWith(taskEntries: activeTasks);
  }
}

// The provider - this is what widgets will access
final tasksProvider = NotifierProvider<TaskEntriesNotifier, TaskEntriesState>(
  () => TaskEntriesNotifier(),
);