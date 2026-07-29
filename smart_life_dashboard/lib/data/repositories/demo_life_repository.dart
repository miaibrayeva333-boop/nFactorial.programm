import '../../domain/entities/dashboard_summary.dart';
import '../../domain/entities/life_task.dart';
import '../../domain/repositories/life_repository.dart';

class DemoLifeRepository implements LifeRepository {
  final List<LifeTask> _tasks = [
    LifeTask(
      id: '1',
      title: 'Finish project presentation',
      dueAt: DateTime.now().add(const Duration(hours: 2)),
      priority: TaskPriority.high,
      category: 'Work',
      subtasks: const ['Review slides', 'Practice pitch'],
    ),
    LifeTask(
      id: '2',
      title: '30 minute evening walk',
      dueAt: DateTime.now().add(const Duration(hours: 7)),
      priority: TaskPriority.medium,
      category: 'Wellness',
      recurrence: 'Daily',
    ),
    LifeTask(
      id: '3',
      title: 'Read 20 pages',
      dueAt: DateTime.now().add(const Duration(hours: 9)),
      priority: TaskPriority.low,
      category: 'Personal',
    ),
  ];

  @override
  Future<DashboardSummary> loadDashboard() async => DashboardSummary(
        topPriority: _tasks.first.title,
        tasks: List.unmodifiable(_tasks),
        habitProgress: .72,
        waterGlasses: 5,
        budgetRemaining: 1240,
        mood: 'Focused',
        productivity: .84,
      );

  @override
  Future<List<LifeTask>> loadTasks() async => List.unmodifiable(_tasks);

  @override
  Future<void> saveTask(LifeTask task) async {
    final index = _tasks.indexWhere((item) => item.id == task.id);
    index < 0 ? _tasks.add(task) : _tasks[index] = task;
  }

  @override
  Future<void> deleteTask(String id) async {
    _tasks.removeWhere((task) => task.id == id);
  }

  @override
  Future<void> reorderTasks(int oldIndex, int newIndex) async {
    if (newIndex > oldIndex) newIndex -= 1;
    _tasks.insert(newIndex, _tasks.removeAt(oldIndex));
  }
}

