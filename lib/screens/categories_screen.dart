import 'package:flutter/material.dart';
import '../models/habit.dart';
import '../widgets/category_chips.dart';
import '../widgets/habit_tile.dart';

class CategoriesScreen extends StatelessWidget {
  final List<Habit> habits;
  const CategoriesScreen({super.key, required this.habits});

  int _countFor(String category) {
    int count = 0;
    for (final h in habits) {
      if (h.category == category) count++;
    }
    return count;
  }

  @override
  Widget build(BuildContext context) {
    final names = categories.sublist(1); // skips 'All' (index 0)
    return Scaffold(
      appBar: AppBar(title: const Text('Categories')),
      body: GridView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: names.length,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          mainAxisSpacing: 12,
          crossAxisSpacing: 12,
        ),
        itemBuilder: (context, index) {
          final name = names[index];
          final count = _countFor(name);
          return Card(
            child: InkWell(
              // Send the chosen category back to HomeScreen
              onTap: () => Navigator.pop(context, name),
              child: Column(
                children: [
                  Icon(iconFor(name), size: 40),
                  const SizedBox(height: 8),
                  Text(name, style: Theme.of(context).textTheme.titleMedium),
                  Text(count == 1 ? '1 habit' : '$count habits'),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
