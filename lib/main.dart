import 'package:flutter/material.dart';
import 'exercise1_core_widgets.dart';
import 'exercise2_input_controls.dart';
import 'exercise3_layout.dart';
import 'exercise4_scaffold_theme.dart';
import 'exercise5_debug_fixes.dart';

/// Thêm điểm vào (entrypoint) và MyApp wrapper để chạy ứng dụng.
void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Lab 4 – Flutter UI Fundamentals',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        useMaterial3: false,
      ),
      home: const Lab4Menu(),
    );
  }
}

/// Lab 4 – Flutter UI Fundamentals
/// Menu screen that links to all 5 exercises.

class Lab4Menu extends StatelessWidget {
  const Lab4Menu({super.key});

  @override
  Widget build(BuildContext context) {
    final exercises = [
      _ExerciseItem(
        number: 1,
        title: 'Core Widgets',
        subtitle: 'Text, Image, Icon, Card, ListTile',
        icon: Icons.widgets,
        color: Colors.deepPurple,
        page: const CoreWidgetsDemo(),
      ),
      _ExerciseItem(
        number: 2,
        title: 'Input Controls',
        subtitle: 'Slider, Switch, RadioListTile, DatePicker',
        icon: Icons.tune,
        color: Colors.teal,
        page: const InputControlsDemo(),
      ),
      _ExerciseItem(
        number: 3,
        title: 'Layout',
        subtitle: 'Column, Row, Padding, ListView',
        icon: Icons.view_column,
        color: Colors.indigo,
        page: const LayoutDemo(),
      ),
      _ExerciseItem(
        number: 4,
        title: 'Scaffold & Theme',
        subtitle: 'AppBar, FAB, ThemeData, Dark Mode',
        icon: Icons.color_lens,
        color: Colors.deepOrange,
        page: const ScaffoldThemeDemo(),
      ),
      _ExerciseItem(
        number: 5,
        title: 'Debug & Fix',
        subtitle: 'Common UI errors & solutions',
        icon: Icons.bug_report,
        color: Colors.red,
        page: const DebugFixesDemo(),
      ),
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Lab 4 – Flutter UI Fundamentals'),
        backgroundColor: Colors.blue[800],
        foregroundColor: Colors.white,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: exercises.length,
        itemBuilder: (context, index) {
          final ex = exercises[index];
          return Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: Card(
              elevation: 3,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              child: ListTile(
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 8,
                ),
                leading: CircleAvatar(
                  backgroundColor: ex.color,
                  foregroundColor: Colors.white,
                  child: Icon(ex.icon),
                ),
                title: Text(
                  'Exercise ${ex.number}: ${ex.title}',
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                subtitle: Text(ex.subtitle),
                trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => ex.page),
                  );
                },
              ),
            ),
          );
        },
      ),
    );
  }
}

/// Helper data class for exercise list items.
class _ExerciseItem {
  final int number;
  final String title;
  final String subtitle;
  final IconData icon;
  final Color color;
  final Widget page;

  _ExerciseItem({
    required this.number,
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.color,
    required this.page,
  });
}

