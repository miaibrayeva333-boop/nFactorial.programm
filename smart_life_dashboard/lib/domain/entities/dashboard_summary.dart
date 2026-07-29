import 'life_task.dart';

class DashboardSummary {
  const DashboardSummary({
    required this.topPriority,
    required this.tasks,
    required this.habitProgress,
    required this.waterGlasses,
    required this.budgetRemaining,
    required this.mood,
    required this.productivity,
  });

  final String topPriority;
  final List<LifeTask> tasks;
  final double habitProgress;
  final int waterGlasses;
  final double budgetRemaining;
  final String mood;
  final double productivity;
}

