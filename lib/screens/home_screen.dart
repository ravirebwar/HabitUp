import 'package:flutter/material.dart';
import '../models/habit.dart';
import '../widgets/category_chips.dart';
import '../widgets/habit_list.dart';
import '../widgets/summary_card.dart';
import 'add_habit_screen.dart';
import 'categories_screen.dart';
import 'habit_details_screen.dart';
import '../services/advice_screen.dart';

class HomeScreen extends StatefulWidget {
  final bool isDark;
  final VoidCallback onToggleTheme;
  const HomeScreen({
    super.key,
    required this.isDark,
    required this.onToggleTheme,
  });

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  // STATE lives here, in the parent. Children only receive it.
  final List<Habit> _habits = [...sampleHabits];
  String _category = 'All';

  @override
  void initState() {
    super.initState();
    print('initState: HomeScreen Created');
  }

   Future<void> _addHabit() async {
    final habit = await Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const AddHabitScreen()),
    );
    if (!mounted || habit == null) return;
    setState(() {
      _habits.insert(0, habit);
    });
  }

  // Open the categories grid and wait for the chosen category
  Future<void> _openCategories() async {
    final picked = await Navigator.push<String>(
      context,
      MaterialPageRoute(
        builder: (context) => CategoriesScreen(habits: _habits),
      ),
    );
    if (!mounted || picked == null) return;
    _selectCategory(picked);
  }

  void _openDetails(Habit habit) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => HabitDetailsScreen(habit: habit),
      ),
    );
  }

  void _toggleHabit(Habit habit) {
    setState(() {
      final i = _habits.indexWhere((h) => h.id == habit.id);
      if (i == -1) return;
      final done = !habit.doneToday;
      final newStreak = done ? habit.streak + 1 : habit.streak - 1;
      _habits[i] = habit.copyWith(
        doneToday: done,
        streak: newStreak < 0 ? 0 : newStreak,
      );
    });
  }

  void _deleteHabit(Habit habit) {
    final index = _habits.indexOf(habit);
    setState(() {
      _habits.remove(habit);
    });
    final controller = ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(' ${habit.title} DELETED'),
        duration: const Duration(seconds: 3),
        persist: false,
        action: SnackBarAction(
          label: 'Undo',
          onPressed: () {
            setState(() {
              _habits.insert(index.clamp(0, _habits.length), habit);
            });
          },
        ),
      ),
    );
    // Close the snackbar by hand after 3 seconds
    Future.delayed(const Duration(seconds: 3), controller.close);
  }

  void _selectCategory(String category) {
    setState(() {
      _category = category;
    });
  }

  List<Habit> _filtered() {
    if (_category == 'All') return _habits;
    final result = <Habit>[];
    for (final h in _habits) {
      if (h.category == _category) result.add(h);
    }
    return result;
  }

  @override
  Widget build(BuildContext context) {
    final visible = _filtered();
    final chips = CategoryChips(
      selected: _category,
      onSelected: _selectCategory,
    );
    final card = SummaryCard(done: doneCount(visible), total: visible.length);
    final list = HabitList(
      habits: visible,
      onTap: _openDetails,
      onToggle: _toggleHabit,
      onDelete: _deleteHabit,
    );

    return Scaffold(
      appBar: AppBar(
        title: const Text('HabitUp'),
        actions: [
          IconButton(
            icon: const Icon(Icons.lightbulb),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => AdviceScreen(
                    done: doneCount(_habits),
                    total: _habits.length,
                  ),
                ),
              );
            },
          ),
          IconButton(
            icon: const Icon(Icons.grid_view),
            onPressed: _openCategories,
          ),
          IconButton(
            icon: const Icon(Icons.info_outline),
            onPressed: () {
              Navigator.pushNamed(context, '/about');
            },
          ),
          IconButton(
            icon: Icon(widget.isDark ? Icons.light_mode : Icons.dark_mode),
            onPressed: widget.onToggleTheme,
          ),
        ],
      ),
      body: LayoutBuilder(
        builder: (context, constraints) {
          if (constraints.maxWidth < 600) {
            return Column(
              children: [card, chips, Expanded(child: list)],
            );
          }
          return Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(width: 360, child: Column(children: [card, chips])),
              Expanded(child: list),
            ],
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _addHabit,
        child: const Icon(Icons.add),
      ),
    );
  }
}