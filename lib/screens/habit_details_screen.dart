import 'package:flutter/material.dart';
import '../models/habit.dart';

class HabitDetailsScreen extends StatelessWidget {
  final Habit habit;
  const HabitDetailsScreen({super.key, required this.habit});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(habit.title)),
      body: ListView(
        padding: const EdgeInsets.all(24),
        children: [
          ListTile(
    leading: const Icon(Icons.category),
    title: const Text('Category'),
    subtitle: Text(habit.category),
  ),
  ListTile(
    leading: const Icon(Icons.calendar_today),
    title: const Text('Start date'),
    subtitle: Text(formatDate(habit.startDate)),
  ),
  ListTile(
    leading: const Icon(Icons.local_fire_department),
    title: const Text('Streak'),
    subtitle: Text(formatStreak(habit.streak)),
  ),
  ListTile(
    leading: const Icon(Icons.check_circle_outline),
    title: const Text('Done today'),
    subtitle: Text(habit.doneToday ? 'Yes' : 'Not yet'),
  ),
        ],
      ),
    );
  }
}