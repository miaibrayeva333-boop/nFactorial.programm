import '../entities/dashboard_summary.dart';
import '../entities/life_task.dart';

abstract interface class LifeRepository {
  Future<DashboardSummary> loadDashboard();
  Future<List<LifeTask>> loadTasks();
  Future<void> saveTask(LifeTask task);
  Future<void> deleteTask(String id);
  Future<void> reorderTasks(int oldIndex, int newIndex);
}

