import 'package:tasky/data/models/task_model.dart';

extension TaskStatistics on Task {
  int get numberOfCompletions => completionDates.length;
}
