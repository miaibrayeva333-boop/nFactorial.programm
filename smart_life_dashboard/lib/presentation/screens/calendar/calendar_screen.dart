import 'package:flutter/material.dart';

class CalendarScreen extends StatelessWidget {
  const CalendarScreen({super.key});

  @override
  Widget build(BuildContext context) => DefaultTabController(
        length: 3,
        child: Scaffold(
          appBar: AppBar(
            title: const Text('Calendar'),
            bottom: const TabBar(
              tabs: [Tab(text: 'Month'), Tab(text: 'Week'), Tab(text: 'Agenda')],
            ),
          ),
          body: const TabBarView(
            children: [
              _CalendarPlaceholder(icon: Icons.calendar_month, label: 'Monthly view'),
              _CalendarPlaceholder(icon: Icons.view_week, label: 'Weekly view'),
              _CalendarPlaceholder(icon: Icons.view_agenda, label: 'Daily agenda'),
            ],
          ),
        ),
      );
}

class _CalendarPlaceholder extends StatelessWidget {
  const _CalendarPlaceholder({required this.icon, required this.label});
  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) => Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [Icon(icon, size: 72), const SizedBox(height: 12), Text(label)],
        ),
      );
}

