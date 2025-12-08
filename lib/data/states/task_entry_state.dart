import 'package:tasky/data/models/task_entry_model.dart';
import 'package:tasky/data/models/task_model.dart';

class TaskEntriesState {
  final List<TaskEntry> taskEntries;
  final bool isLoading;
  final String? error;

  TaskEntriesState({
    required this.taskEntries,
    this.isLoading = false,
    this.error,
  });

  // Create initial state
  factory TaskEntriesState.initial() {
    return TaskEntriesState(
      taskEntries: [
        TaskEntry(Task("Complete project proposal")),
        TaskEntry(Task("Review team feedback")),
        TaskEntry(Task("Schedule client meeting")),
        TaskEntry(Task("Update documentation")),
        TaskEntry(Task("Prepare presentation slides")),
      ],
    );
  }

  // Copy method to create new state (immutability)
  TaskEntriesState copyWith({
    List<TaskEntry>? taskEntries,
    bool? isLoading,
    String? error,
  }) {
    return TaskEntriesState(
      taskEntries: taskEntries ?? this.taskEntries,
      isLoading: isLoading ?? this.isLoading,
      error: error ?? this.error,
    );
  }

  // Computed properties
  int get completedCount => taskEntries.where((t) => t.isCompleted).length;
  int get totalCount => taskEntries.length;
  double get progress => totalCount > 0 ? completedCount / totalCount : 0.0;
}