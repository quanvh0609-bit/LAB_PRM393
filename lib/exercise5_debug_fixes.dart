import 'package:flutter/material.dart';

/// Lab 4 – Exercise 5: Debug & Fix Common UI Errors
/// Demonstrates fixing: ListView in Column, overflow, missing setState, DatePicker context

class DebugFixesDemo extends StatefulWidget {
  const DebugFixesDemo({super.key});

  @override
  State<DebugFixesDemo> createState() => _DebugFixesDemoState();
}

class _DebugFixesDemoState extends State<DebugFixesDemo> {
  // For Fix 3 – setState demo
  int _counter = 0;

  // For Fix 4 – DatePicker
  DateTime _selectedDate = DateTime.now();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Exercise 5 – Debug & Fix'),
        backgroundColor: Colors.red[700],
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        // FIX 2: SingleChildScrollView prevents overflow on small screens
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ===== FIX 1: ListView inside Column =====
            _buildSectionHeader(
              'Fix 1: ListView inside Column',
              'Problem: ListView has infinite height inside Column → crash.\n'
                  'Solution: Wrap ListView in SizedBox or Expanded, or use shrinkWrap + NeverScrollableScrollPhysics.',
            ),
            const SizedBox(height: 8),

            // WRONG WAY (commented out – would crash):
            // Column(children: [ ListView(...) ])  ← RenderBox error!

            // CORRECT WAY: Use SizedBox to constrain height
            Container(
              decoration: BoxDecoration(
                border: Border.all(color: Colors.green, width: 2),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Column(
                children: [
                  Container(
                    padding: const EdgeInsets.all(8),
                    color: Colors.green[50],
                    width: double.infinity,
                    child: const Text(
                      '✅ Fixed: ListView with shrinkWrap + NeverScrollableScrollPhysics',
                      style: TextStyle(
                        color: Colors.green,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  ListView.builder(
                    shrinkWrap: true, // ← Key fix: takes only needed space
                    physics:
                        const NeverScrollableScrollPhysics(), // ← Disable scrolling (parent handles it)
                    itemCount: 3,
                    itemBuilder: (context, index) {
                      return ListTile(
                        leading: const Icon(
                          Icons.check_circle,
                          color: Colors.green,
                        ),
                        title: Text('Item ${index + 1}'),
                      );
                    },
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),

            // ===== FIX 2: Overflow on small screens =====
            _buildSectionHeader(
              'Fix 2: Overflow on Small Screens',
              'Problem: Content overflows the screen → yellow/black stripes.\n'
                  'Solution: Wrap the body in SingleChildScrollView.',
            ),
            const SizedBox(height: 8),
            Container(
              decoration: BoxDecoration(
                border: Border.all(color: Colors.green, width: 2),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Container(
                padding: const EdgeInsets.all(12),
                color: Colors.green[50],
                width: double.infinity,
                child: const Text(
                  '✅ Fixed: This entire page is wrapped in SingleChildScrollView.\n'
                  'Even on small screens, all content is scrollable without overflow!',
                  style: TextStyle(
                    color: Colors.green,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 24),

            // ===== FIX 3: Missing setState =====
            _buildSectionHeader(
              'Fix 3: Missing setState()',
              'Problem: UI does not update when state changes.\n'
                  'Solution: Always call setState(() { ... }) when modifying state variables.',
            ),
            const SizedBox(height: 8),
            Container(
              decoration: BoxDecoration(
                border: Border.all(color: Colors.green, width: 2),
                borderRadius: BorderRadius.circular(8),
              ),
              padding: const EdgeInsets.all(12),
              child: Column(
                children: [
                  Container(
                    padding: const EdgeInsets.all(8),
                    color: Colors.green[50],
                    width: double.infinity,
                    child: const Text(
                      '✅ Fixed: Using setState() to update counter',
                      style: TextStyle(
                        color: Colors.green,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    'Counter: $_counter',
                    style: const TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      // WRONG (commented): onPressed: () { _counter++; }  ← no setState!
                      // CORRECT:
                      ElevatedButton(
                        onPressed: () {
                          setState(() {
                            _counter++; // ← Wrapped in setState to trigger rebuild
                          });
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.green,
                          foregroundColor: Colors.white,
                        ),
                        child: const Text('Increment (with setState)'),
                      ),
                      const SizedBox(width: 12),
                      ElevatedButton(
                        onPressed: () {
                          setState(() {
                            _counter = 0;
                          });
                        },
                        child: const Text('Reset'),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),

            // ===== FIX 4: DatePicker BuildContext =====
            _buildSectionHeader(
              'Fix 4: DatePicker Context Error',
              'Problem: showDatePicker called with wrong BuildContext.\n'
                  'Solution: Use context from the widget tree (build method or Builder).',
            ),
            const SizedBox(height: 8),
            Container(
              decoration: BoxDecoration(
                border: Border.all(color: Colors.green, width: 2),
                borderRadius: BorderRadius.circular(8),
              ),
              padding: const EdgeInsets.all(12),
              child: Column(
                children: [
                  Container(
                    padding: const EdgeInsets.all(8),
                    color: Colors.green[50],
                    width: double.infinity,
                    child: const Text(
                      '✅ Fixed: showDatePicker uses valid BuildContext from widget tree',
                      style: TextStyle(
                        color: Colors.green,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    'Selected: ${_selectedDate.day}/${_selectedDate.month}/${_selectedDate.year}',
                    style: const TextStyle(fontSize: 18),
                  ),
                  const SizedBox(height: 8),
                  // CORRECT: Using context from the build method → valid widget tree context
                  Builder(
                    builder: (BuildContext validContext) {
                      return ElevatedButton.icon(
                        onPressed: () async {
                          // Using validContext from Builder ensures correct widget tree
                          final DateTime? picked = await showDatePicker(
                            context: validContext,
                            initialDate: _selectedDate,
                            firstDate: DateTime(2000),
                            lastDate: DateTime(2100),
                          );
                          if (picked != null) {
                            setState(() {
                              _selectedDate = picked;
                            });
                          }
                        },
                        icon: const Icon(Icons.calendar_today),
                        label: const Text('Pick a Date'),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.green,
                          foregroundColor: Colors.white,
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),
            const SizedBox(height: 32),

            // Summary
            Card(
              color: Colors.blue[50],
              child: const Padding(
                padding: EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '📝 Summary of Fixes',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Colors.blue,
                      ),
                    ),
                    SizedBox(height: 8),
                    Text('1. ListView in Column → use shrinkWrap or Expanded'),
                    Text('2. Overflow → use SingleChildScrollView'),
                    Text('3. State not updating → use setState()'),
                    Text(
                      '4. DatePicker context → use context from widget tree',
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// Helper method to build section headers.
  Widget _buildSectionHeader(String title, String description) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: Colors.red[700],
          ),
        ),
        const SizedBox(height: 4),
        Text(
          description,
          style: const TextStyle(fontSize: 13, color: Colors.grey),
        ),
      ],
    );
  }
}

