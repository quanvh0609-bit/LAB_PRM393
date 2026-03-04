import 'package:flutter/material.dart';

/// Lab 4 – Exercise 2: Input Widgets Demo
/// Demonstrates: Slider, Switch, RadioListTile, DatePicker

class InputControlsDemo extends StatefulWidget {
  const InputControlsDemo({super.key});

  @override
  State<InputControlsDemo> createState() => _InputControlsDemoState();
}

class _InputControlsDemoState extends State<InputControlsDemo> {
  // Slider value
  double _sliderValue = 50;

  // Switch value
  bool _switchValue = false;

  // Radio value
  String _selectedColor = 'Red';

  // Date picker value
  DateTime _selectedDate = DateTime.now();

  /// Shows a DatePicker dialog and updates the selected date.
  Future<void> _pickDate() async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate,
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );
    if (picked != null && picked != _selectedDate) {
      setState(() {
        _selectedDate = picked;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Exercise 2 – Input Controls'),
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // --- Slider Section ---
            Text(
              'Slider',
              style: Theme.of(
                context,
              ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text('Value: ${_sliderValue.toStringAsFixed(1)}'),
            Slider(
              value: _sliderValue,
              min: 0,
              max: 100,
              divisions: 20,
              label: _sliderValue.toStringAsFixed(1),

              onChanged: (value) {
                setState(() {
                  _sliderValue = value;
                });
              },
            ),
            const Divider(height: 32),

            // --- Switch Section ---
            Text(
              'Switch',
              style: Theme.of(
                context,
              ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
            ),
            SwitchListTile(
              title: const Text('Enable Notifications'),
              subtitle: Text(_switchValue ? 'ON' : 'OFF'),
              value: _switchValue,

              onChanged: (value) {
                setState(() {
                  _switchValue = value;
                });
              },
            ),
            const Divider(height: 32),

            // --- RadioListTile Section ---
            Text(
              'Favorite Color',
              style: Theme.of(
                context,
              ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            RadioListTile<String>(
              title: const Text('Red'),
              value: 'Red',
              groupValue: _selectedColor,

              onChanged: (value) {
                setState(() {
                  _selectedColor = value!;
                });
              },
            ),
            RadioListTile<String>(
              title: const Text('Green'),
              value: 'Green',
              groupValue: _selectedColor,

              onChanged: (value) {
                setState(() {
                  _selectedColor = value!;
                });
              },
            ),
            RadioListTile<String>(
              title: const Text('Blue'),
              value: 'Blue',
              groupValue: _selectedColor,

              onChanged: (value) {
                setState(() {
                  _selectedColor = value!;
                });
              },
            ),
            Text(
              'Selected: $_selectedColor',
              style: TextStyle(
                fontSize: 16,
                color: _selectedColor == 'Red'
                    ? Colors.red
                    : _selectedColor == 'Green'
                    ? Colors.green
                    : Colors.blue,
              ),
            ),
            const Divider(height: 32),

            // --- DatePicker Section ---
            Text(
              'Date Picker',
              style: Theme.of(
                context,
              ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                Text(
                  'Selected: ${_selectedDate.day}/${_selectedDate.month}/${_selectedDate.year}',
                  style: const TextStyle(fontSize: 16),
                ),
                const Spacer(),
                ElevatedButton.icon(
                  onPressed: _pickDate,
                  icon: const Icon(Icons.calendar_today),
                  label: const Text('Pick Date'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.teal,
                    foregroundColor: Colors.white,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

