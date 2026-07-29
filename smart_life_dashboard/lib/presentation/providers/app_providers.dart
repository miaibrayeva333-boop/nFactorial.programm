import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/repositories/demo_life_repository.dart';
import '../../domain/entities/dashboard_summary.dart';
import '../../domain/entities/life_task.dart';
import '../../domain/repositories/life_repository.dart';

final repositoryProvider = Provider<LifeRepository>(
  (ref) => DemoLifeRepository(),
);

final dashboardProvider = FutureProvider<DashboardSummary>(
  (ref) => ref.watch(repositoryProvider).loadDashboard(),
);

final tasksProvider = AsyncNotifierProvider<TasksNotifier, List<LifeTask>>(
  TasksNotifier.new,
);

class TasksNotifier extends AsyncNotifier<List<LifeTask>> {
  LifeRepository get _repository => ref.read(repositoryProvider);

  @override
  Future<List<LifeTask>> build() => _repository.loadTasks();

  Future<void> toggle(LifeTask task) async {
    await _repository.saveTask(task.copyWith(isComplete: !task.isComplete));
    ref.invalidate(dashboardProvider);
    state = AsyncData(await _repository.loadTasks());
  }

  Future<void> delete(String id) async {
    await _repository.deleteTask(id);
    ref.invalidate(dashboardProvider);
    state = AsyncData(await _repository.loadTasks());
  }

  Future<void> reorder(int oldIndex, int newIndex) async {
    await _repository.reorderTasks(oldIndex, newIndex);
    state = AsyncData(await _repository.loadTasks());
  }
}

final themeModeProvider = NotifierProvider<ThemeModeNotifier, ThemeMode>(
  ThemeModeNotifier.new,
);

class ThemeModeNotifier extends Notifier<ThemeMode> {
  @override
  ThemeMode build() => ThemeMode.system;
  void toggle() => state =
      state == ThemeMode.dark ? ThemeMode.light : ThemeMode.dark;
}

