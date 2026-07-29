import 'package:flutter_test/flutter_test.dart';
import 'package:smart_life_dashboard/data/repositories/demo_life_repository.dart';
import 'package:smart_life_dashboard/domain/usecases/get_dashboard.dart';

void main() {
  test('dashboard returns seeded example data', () async {
    final summary = await GetDashboard(DemoLifeRepository())();
    expect(summary.tasks, isNotEmpty);
    expect(summary.productivity, inInclusiveRange(0, 1));
  });
}

