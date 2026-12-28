import 'package:flutter/material.dart';
import 'screens/about_screen.dart';
import 'screens/home_screen.dart';
import 'theme/app_theme.dart';

void main() {
  runApp(const HabitUpApp());
}

class HabitUpApp extends StatefulWidget {
  const HabitUpApp({super.key});

  @override
  State<HabitUpApp> createState() => _HabitUpAppState();
}

class _HabitUpAppState extends State<HabitUpApp> {
  // Theme mode lives here because the whole app depends on it.
  ThemeMode _themeMode = ThemeMode.light;

  void _toggleTheme() {
    setState(() {
      _themeMode =
          _themeMode == ThemeMode.light ? ThemeMode.dark : ThemeMode.light;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'HabitUp',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light(),
      darkTheme: AppTheme.dark(),
      themeMode: _themeMode,
      home: HomeScreen(
        isDark: _themeMode == ThemeMode.dark,
        onToggleTheme: _toggleTheme,
      ),
      // Named routes: screens that need no data
      routes: {
        '/about': (context) => const AboutScreen(),
      },
    );
  }
}
