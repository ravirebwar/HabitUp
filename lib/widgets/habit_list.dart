import 'package:flutter/material.dart';
import '../models/habit.dart';
import 'habit_tile.dart';

class HabitList extends StatelessWidget {
  final List<Habit> habits;
  final ValueChanged<Habit> onTap;
  final ValueChanged<Habit> onToggle;
  final ValueChanged<Habit> onDelete;
  const HabitList({
    super.key,
    required this.habits,
    required this.onTap,
    required this.onToggle,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Text(
            'My Habits',
            style: Theme.of(context).textTheme.titleMedium,
          ),
        ),
        Expanded(
          child: habits.isEmpty
              ? const Center(child: Text('No Habits Yet'))
              : ListView.builder(
                  itemCount: habits.length,
                  itemBuilder: (context, index) {
                    final h = habits[index];
                    // Swipe left to delete
                    return Dismissible(
                      key: ValueKey(h.id),
                      direction: DismissDirection.endToStart,
                      background: Container(
                        color: Colors.red,
                        alignment: Alignment.centerRight,
                        padding: const EdgeInsets.only(right: 24),
                        child: const Icon(Icons.delete, color: Colors.white),
                      ),
                      onDismissed: (_) => onDelete(h),
                      child: HabitTile(
                        habit: h,
                        onTap: () => onTap(h),
                        onToggle: () => onToggle(h),
                      ),
                    );
                  },
                ),
        ),
      ],
    );
  }
}
