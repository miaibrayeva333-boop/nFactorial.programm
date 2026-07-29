enum TaskPriority { low, medium, high }

class LifeTask {
  const LifeTask({
    required this.id,
    required this.title,
    required this.dueAt,
    required this.priority,
    required this.category,
    this.isComplete = false,
    this.subtasks = const [],
    this.recurrence,
  });

  final String id;
  final String title;
  final DateTime dueAt;
  final TaskPriority priority;
  final String category;
  final bool isComplete;
  final List<String> subtasks;
  final String? recurrence;

  LifeTask copyWith({bool? isComplete, String? title}) => LifeTask(
        id: id,
        title: title ?? this.title,
        dueAt: dueAt,
        priority: priority,
        category: category,
        isComplete: isComplete ?? this.isComplete,
        subtasks: subtasks,
        recurrence: recurrence,
      );
}

