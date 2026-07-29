import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../providers/app_providers.dart';

class TasksScreen extends ConsumerWidget {
  const TasksScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final tasks = ref.watch(tasksProvider);
    return Scaffold(
      appBar: AppBar(title: const Text('Tasks')),
      body: Column(
        children: [
          const Padding(
            padding: EdgeInsets.fromLTRB(16, 8, 16, 12),
            child: SearchBar(
              hintText: 'Search tasks',
              leading: Icon(Icons.search),
              trailing: [Icon(Icons.tune)],
            ),
          ),
          Expanded(
            child: tasks.when(
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (error, stack) => Center(child: Text('$error')),
              data: (items) => ReorderableListView.builder(
                padding: const EdgeInsets.fromLTRB(12, 0, 12, 100),
                itemCount: items.length,
                onReorder: ref.read(tasksProvider.notifier).reorder,
                itemBuilder: (context, index) {
                  final task = items[index];
                  return Card(
                    key: ValueKey(task.id),
                    child: Dismissible(
                      key: ValueKey('dismiss-${task.id}'),
                      background: Container(color: Colors.red),
                      onDismissed: (_) =>
                          ref.read(tasksProvider.notifier).delete(task.id),
                      child: CheckboxListTile(
                        value: task.isComplete,
                        title: Text(task.title),
                        subtitle: Text('${task.category} • ${task.priority.name}'),
                        secondary: const Icon(Icons.drag_handle),
                        onChanged: (_) =>
                            ref.read(tasksProvider.notifier).toggle(task),
                      ),
                    ),
                  );
                },
              ),
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        child: const Icon(Icons.add),
      ),
    );
  }
}

