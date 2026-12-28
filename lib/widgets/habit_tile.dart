import 'package:flutter/material.dart';
import '../models/habit.dart';

class HabitTile extends StatelessWidget {
  final Habit habit;
  final VoidCallback onTap;
  final VoidCallback onToggle;
  const HabitTile({
    super.key,
    required this.habit,
    required this.onTap,
    required this.onToggle,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: CircleAvatar(child: Icon(iconFor(habit.category))),
      title: Text(
        habit.title,
        style: TextStyle(
          decoration: habit.doneToday ? TextDecoration.lineThrough : null,
        ),
      ),
       subtitle: Text('${habit.category} • ${formatDate(habit.startDate)} • 🔥 ${formatStreak(habit.streak)}'),
      trailing: Checkbox(
        value: habit.doneToday,
        onChanged: (_) => onToggle(),
      ),
      onTap: onTap,
    );
  }
}

IconData iconFor(String category) {
  switch (category) {
    case 'Health':
      return Icons.favorite;
    case 'Fitness':
      return Icons.directions_run;
    case 'Study':
      return Icons.menu_book;
    case 'Mind':
      return Icons.self_improvement;
    default:
      return Icons.check_circle_outline;
  }
}
