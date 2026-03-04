import 'package:flutter/material.dart';

/// Lab 4 – Exercise 4: Scaffold, AppBar, FAB & Theme
/// Demonstrates: Complete screen structure with dark mode toggle

class ScaffoldThemeDemo extends StatefulWidget {
  const ScaffoldThemeDemo({super.key});

  @override
  State<ScaffoldThemeDemo> createState() => _ScaffoldThemeDemoState();
}

class _ScaffoldThemeDemoState extends State<ScaffoldThemeDemo> {
  // Controls dark mode toggle
  bool _isDarkMode = false;

  // Counter for FAB demo
  int _counter = 0;

  @override
  Widget build(BuildContext context) {
    // Define light and dark themes
    final ThemeData lightTheme = ThemeData(
      brightness: Brightness.light,
      colorSchemeSeed: Colors.deepOrange,
      useMaterial3: true,
    );

    final ThemeData darkTheme = ThemeData(
      brightness: Brightness.dark,
      colorSchemeSeed: Colors.deepOrange,
      useMaterial3: true,
    );

    // Use MaterialApp with themeMode to toggle between light/dark
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: lightTheme,
      darkTheme: darkTheme,
      themeMode: _isDarkMode ? ThemeMode.dark : ThemeMode.light,
      home: Scaffold(
        // --- AppBar ---
        appBar: AppBar(
          title: const Text('Exercise 4 – Scaffold & Theme'),
          leading: IconButton(
            icon: const Icon(Icons.arrow_back),
            onPressed: () => Navigator.of(context).pop(),
          ),
          actions: [
            // Dark mode toggle in AppBar
            IconButton(
              icon: Icon(_isDarkMode ? Icons.light_mode : Icons.dark_mode),
              tooltip: _isDarkMode
                  ? 'Switch to Light Mode'
                  : 'Switch to Dark Mode',
              onPressed: () {
                setState(() {
                  _isDarkMode = !_isDarkMode;
                });
              },
            ),
          ],
        ),

        // --- Body ---
        body: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Theme status card
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Row(
                    children: [
                      Icon(
                        _isDarkMode ? Icons.dark_mode : Icons.light_mode,
                        size: 40,
                        color: Colors.deepOrange,
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'Current Theme',
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              _isDarkMode ? 'Dark Mode' : 'Light Mode',
                              style: TextStyle(
                                fontSize: 14,
                                color: _isDarkMode
                                    ? Colors.grey[400]
                                    : Colors.grey[600],
                              ),
                            ),
                          ],
                        ),
                      ),
                      Switch(
                        value: _isDarkMode,
                        onChanged: (value) {
                          setState(() {
                            _isDarkMode = value;
                          });
                        },
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 16),

              // Counter display
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    children: [
                      const Text(
                        'FAB Counter',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        '$_counter',
                        style: const TextStyle(
                          fontSize: 48,
                          fontWeight: FontWeight.bold,
                          color: Colors.deepOrange,
                        ),
                      ),
                      const SizedBox(height: 8),
                      const Text(
                        'Tap the FAB to increment',
                        style: TextStyle(color: Colors.grey),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 16),

              // ThemeData information
              const Text(
                'ThemeData Properties Used:',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              _buildInfoTile(
                Icons.palette,
                'colorSchemeSeed',
                'Colors.deepOrange',
              ),
              _buildInfoTile(
                Icons.brightness_6,
                'brightness',
                _isDarkMode ? 'Brightness.dark' : 'Brightness.light',
              ),
              _buildInfoTile(Icons.design_services, 'useMaterial3', 'true'),
              _buildInfoTile(
                Icons.swap_horiz,
                'themeMode',
                _isDarkMode ? 'ThemeMode.dark' : 'ThemeMode.light',
              ),
            ],
          ),
        ),

        // --- FloatingActionButton ---
        floatingActionButton: FloatingActionButton.extended(
          onPressed: () {
            setState(() {
              _counter++;
            });
          },
          icon: const Icon(Icons.add),
          label: const Text('Increment'),
        ),
      ),
    );
  }

  /// Helper to display theme info as a ListTile.
  Widget _buildInfoTile(IconData icon, String property, String value) {
    return ListTile(
      leading: Icon(icon, color: Colors.deepOrange),
      title: Text(property),
      trailing: Text(
        value,
        style: const TextStyle(fontWeight: FontWeight.w600),
      ),
    );
  }
}

