import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../../providers/app_providers.dart';
import '../../widgets/metric_card.dart';

class DashboardScreen extends ConsumerWidget {
  const DashboardScreen({super.key});

  String _greeting() {
    final hour = DateTime.now().hour;
    if (hour < 12) return 'Good morning';
    if (hour < 18) return 'Good afternoon';
    return 'Good evening';
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final dashboard = ref.watch(dashboardProvider);
    return Scaffold(
      body: SafeArea(
        child: RefreshIndicator(
          onRefresh: () => ref.refresh(dashboardProvider.future),
          child: CustomScrollView(
            slivers: [
              SliverPadding(
                padding: const EdgeInsets.fromLTRB(20, 18, 20, 8),
                sliver: SliverToBoxAdapter(
                  child: Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              '${_greeting()}, Alex',
                              style: Theme.of(context).textTheme.headlineSmall,
                            ),
                            Text(DateFormat('EEEE, MMMM d').format(DateTime.now())),
                          ],
                        ),
                      ),
                      IconButton.filledTonal(
                        onPressed: () =>
                            ref.read(themeModeProvider.notifier).toggle(),
                        icon: const Icon(Icons.dark_mode_outlined),
                      ),
                    ],
                  ),
                ),
              ),
              dashboard.when(
                loading: () => const SliverFillRemaining(
                  child: Center(child: CircularProgressIndicator()),
                ),
                error: (error, stack) => SliverFillRemaining(
                  child: Center(child: Text('Could not load dashboard: $error')),
                ),
                data: (data) => SliverPadding(
                  padding: const EdgeInsets.fromLTRB(20, 12, 20, 100),
                  sliver: SliverList.list(children: [
                    Card(
                      color: Theme.of(context).colorScheme.primaryContainer,
                      child: Padding(
                        padding: const EdgeInsets.all(22),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text('TODAY’S TOP PRIORITY'),
                            const SizedBox(height: 10),
                            Text(
                              data.topPriority,
                              style: Theme.of(context).textTheme.titleLarge,
                            ),
                            const SizedBox(height: 14),
                            LinearProgressIndicator(
                              value: data.productivity,
                              borderRadius: BorderRadius.circular(8),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 18),
                    Text('Your day', style: Theme.of(context).textTheme.titleLarge),
                    const SizedBox(height: 10),
                    GridView.count(
                      crossAxisCount: MediaQuery.sizeOf(context).width > 700 ? 4 : 2,
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      childAspectRatio: 1.15,
                      mainAxisSpacing: 10,
                      crossAxisSpacing: 10,
                      children: [
                        MetricCard(
                          icon: Icons.local_drink_outlined,
                          label: 'Water',
                          value: '${data.waterGlasses}/8',
                          color: Colors.blue,
                        ),
                        MetricCard(
                          icon: Icons.repeat_rounded,
                          label: 'Habits',
                          value: '${(data.habitProgress * 100).round()}%',
                          color: Colors.green,
                        ),
                        MetricCard(
                          icon: Icons.account_balance_wallet_outlined,
                          label: 'Budget left',
                          value: '\$${data.budgetRemaining.toStringAsFixed(0)}',
                          color: Colors.orange,
                        ),
                        MetricCard(
                          icon: Icons.mood,
                          label: 'Mood',
                          value: data.mood,
                          color: Colors.pink,
                        ),
                      ],
                    ),
                    const SizedBox(height: 18),
                    ListTile(
                      contentPadding: const EdgeInsets.symmetric(horizontal: 8),
                      title: const Text('Today’s tasks'),
                      subtitle: Text('${data.tasks.length} planned'),
                      trailing: Text('${(data.productivity * 100).round()}% productive'),
                    ),
                    ...data.tasks.take(3).map(
                          (task) => Card(
                            child: CheckboxListTile(
                              value: task.isComplete,
                              title: Text(task.title),
                              subtitle: Text(task.category),
                              onChanged: (_) => ref
                                  .read(tasksProvider.notifier)
                                  .toggle(task),
                            ),
                          ),
                        ),
                    const SizedBox(height: 18),
                    Text('Upcoming',
                        style: Theme.of(context).textTheme.titleLarge),
                    const SizedBox(height: 10),
                    const Card(
                      child: ListTile(
                        leading: CircleAvatar(child: Icon(Icons.event_outlined)),
                        title: Text('Weekly planning'),
                        subtitle: Text('Today • 4:00 PM'),
                        trailing: Icon(Icons.chevron_right),
                      ),
                    ),
                    const SizedBox(height: 18),
                    Text('Everything else',
                        style: Theme.of(context).textTheme.titleLarge),
                    const SizedBox(height: 10),
                    const _FeatureGrid(),
                  ]),
                ),
              ),
            ],
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => showModalBottomSheet<void>(
          context: context,
          showDragHandle: true,
          builder: (context) => const _AssistantSheet(),
        ),
        icon: const Icon(Icons.auto_awesome),
        label: const Text('Ask AI'),
      ),
    );
  }
}

class _FeatureGrid extends StatelessWidget {
  const _FeatureGrid();

  @override
  Widget build(BuildContext context) {
    const features = [
      (Icons.repeat_rounded, 'Habits', '12 day streak'),
      (Icons.note_alt_outlined, 'Notes', 'Rich notes & voice'),
      (Icons.pie_chart_outline, 'Budget', 'Monthly report'),
      (Icons.favorite_outline, 'Wellness', 'Sleep & journal'),
      (Icons.notifications_outlined, 'Reminders', 'Smart alerts'),
      (Icons.bar_chart_rounded, 'Insights', 'Weekly review'),
    ];
    return GridView.builder(
      itemCount: features.length,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        childAspectRatio: 1.65,
        mainAxisSpacing: 10,
        crossAxisSpacing: 10,
      ),
      itemBuilder: (context, index) {
        final feature = features[index];
        return Card(
          child: InkWell(
            borderRadius: BorderRadius.circular(24),
            onTap: () {},
            child: Padding(
              padding: const EdgeInsets.all(14),
              child: Row(
                children: [
                  Icon(feature.$1),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(feature.$2),
                        Text(
                          feature.$3,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: Theme.of(context).textTheme.bodySmall,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}

class _AssistantSheet extends StatelessWidget {
  const _AssistantSheet();

  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.fromLTRB(20, 0, 20, 32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Smart Assistant', style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: 8),
            const Text('What would you like help with?'),
            const SizedBox(height: 16),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                'Plan my day',
                'Prioritize tasks',
                'Summarize schedule',
                'Suggest free time',
                'Recommend a break',
                'Reschedule unfinished tasks',
              ].map((label) => ActionChip(label: Text(label), onPressed: () {})).toList(),
            ),
          ],
        ),
      );
}
