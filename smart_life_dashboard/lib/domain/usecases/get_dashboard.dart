import '../entities/dashboard_summary.dart';
import '../repositories/life_repository.dart';

class GetDashboard {
  const GetDashboard(this._repository);
  final LifeRepository _repository;

  Future<DashboardSummary> call() => _repository.loadDashboard();
}

