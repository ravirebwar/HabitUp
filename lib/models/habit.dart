class Habit {
  final int id;
  final String title;
  final String category;
  final int streak; // days in a row
  final bool doneToday;
  final DateTime startDate;

  Habit({
    required this.id,
    required this.title,
    required this.category,
    required this.startDate,
    this.streak = 0,
    this.doneToday = false,
  });

  // Habit is immutable, so to "change" it we make a modified copy.
  Habit copyWith({int? streak, bool? doneToday}) {
    return Habit(
      id: id,
      title: title,
      category: category,
      startDate: startDate,
      streak: streak ?? this.streak,
      doneToday: doneToday ?? this.doneToday,
    );
  }

  @override
  String toString() => '$title ($category): ${formatStreak(streak)}';
}

final List<Habit> sampleHabits = [
  for (int copy = 0; copy < 3; copy++)
    Habit(id: copy + 1, title: 'Drink water', category: 'Health',
        streak: 5, startDate: DateTime(2026, 11, 20)),
  Habit(id: 4, title: 'Morning run', category: 'Fitness',
      streak: 3, startDate: DateTime(2026, 12, 1)),
  Habit(id: 5, title: 'Read 20 pages', category: 'Study',
      streak: 8, doneToday: true, startDate: DateTime(2026, 11, 15)),
  Habit(id: 6, title: 'Take vitamins', category: 'Health',
      streak: 1, startDate: DateTime(2026, 12, 10)),
  Habit(id: 7, title: 'Do homework', category: 'Study',
      streak: 12, doneToday: true, startDate: DateTime(2026, 11, 1)),
  Habit(id: 8, title: 'No phone for 1 hour', category: 'Mind',
      streak: 0, startDate: DateTime(2026, 12, 20)),
];

int doneCount(List<Habit> habits) {
  int count = 0;
  for (final h in habits) {
    if (h.doneToday) count++;
  }
  return count;
}

String formatStreak(int days) {
  return days == 1 ? '1 day' : '$days days';
}

String formatDate(DateTime d) => '${d.day}/${d.month}/${d.year}';
