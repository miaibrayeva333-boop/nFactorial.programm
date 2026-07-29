import 'package:flutter/material.dart';

class GoalsScreen extends StatelessWidget {
  const GoalsScreen({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('Goals')),
        body: ListView(
          padding: const EdgeInsets.all(16),
          children: const [
            _GoalCard(title: 'Run a half marathon', progress: .65, milestone: '8 of 12 weeks'),
            _GoalCard(title: 'Build an emergency fund', progress: .42, milestone: '\$4,200 of \$10,000'),
            _GoalCard(title: 'Learn conversational Spanish', progress: .78, milestone: 'Level B1'),
          ],
        ),
        floatingActionButton: const FloatingActionButton(
          onPressed: null,
          child: Icon(Icons.add),
        ),
      );
}

class _GoalCard extends StatelessWidget {
  const _GoalCard({
    required this.title,
    required this.progress,
    required this.milestone,
  });
  final String title;
  final double progress;
  final String milestone;

  @override
  Widget build(BuildContext context) => Card(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: Theme.of(context).textTheme.titleMedium),
              const SizedBox(height: 8),
              Text(milestone),
              const SizedBox(height: 14),
              TweenAnimationBuilder<double>(
                tween: Tween(begin: 0, end: progress),
                duration: const Duration(milliseconds: 700),
                builder: (context, value, child) =>
                    LinearProgressIndicator(value: value),
              ),
            ],
          ),
        ),
      );
}

