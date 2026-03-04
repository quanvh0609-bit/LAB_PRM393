import 'package:flutter/material.dart';

/// Lab 4 – Exercise 3: Layout Basics
/// Demonstrates: Column, Row, Padding, SizedBox, ListView.builder

class LayoutDemo extends StatelessWidget {
  const LayoutDemo({super.key});

  // Sample movie data
  static const List<Map<String, String>> _movies = [
    {'title': 'The Shawshank Redemption', 'year': '1994', 'rating': '⭐ 9.3'},
    {'title': 'The Godfather', 'year': '1972', 'rating': '⭐ 9.2'},
    {'title': 'The Dark Knight', 'year': '2008', 'rating': '⭐ 9.0'},
    {'title': 'Pulp Fiction', 'year': '1994', 'rating': '⭐ 8.9'},
    {'title': 'Forrest Gump', 'year': '1994', 'rating': '⭐ 8.8'},
    {'title': 'Inception', 'year': '2010', 'rating': '⭐ 8.8'},
    {'title': 'The Matrix', 'year': '1999', 'rating': '⭐ 8.7'},
    {'title': 'Interstellar', 'year': '2014', 'rating': '⭐ 8.7'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Exercise 3 – Layout'),
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // --- Header Section ---
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Top Movies',
                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: Colors.indigo,
                  ),
                ),
                const SizedBox(height: 4),
                const Text(
                  'Browse the best movies of all time',
                  style: TextStyle(color: Colors.grey),
                ),
              ],
            ),
          ),

          // --- Stats Row ---
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              children: [
                _buildStatCard('Total', '${_movies.length}', Colors.indigo),
                const SizedBox(width: 12),
                _buildStatCard('Avg Rating', '⭐ 8.9', Colors.amber),
                const SizedBox(width: 12),
                _buildStatCard('Genres', '5+', Colors.teal),
              ],
            ),
          ),
          const SizedBox(height: 16),

          // --- Divider ---
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 16),
            child: Divider(),
          ),

          // --- Movie List Header ---
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
            child: Row(
              children: [
                const Icon(Icons.movie, color: Colors.indigo),
                const SizedBox(width: 8),
                Text(
                  'Movie List',
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),

          // --- Movie ListView (wrapped in Expanded to avoid overflow) ---
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: _movies.length,
              itemBuilder: (context, index) {
                final movie = _movies[index];
                return Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: Card(
                    elevation: 2,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: ListTile(
                      leading: CircleAvatar(
                        backgroundColor: Colors.indigo,
                        foregroundColor: Colors.white,
                        child: Text('${index + 1}'),
                      ),
                      title: Text(
                        movie['title']!,
                        style: const TextStyle(fontWeight: FontWeight.w600),
                      ),
                      subtitle: Text('${movie['year']}  •  ${movie['rating']}'),
                      trailing: const Icon(Icons.chevron_right),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  /// Helper to build a stat card in the Row.
  Widget _buildStatCard(String label, String value, Color color) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: color.withValues(alpha: 0.1),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: color.withValues(alpha: 0.3)),
        ),
        child: Column(
          children: [
            Text(
              value,
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: color,
              ),
            ),
            const SizedBox(height: 4),
            Text(label, style: TextStyle(fontSize: 12, color: color)),
          ],
        ),
      ),
    );
  }
}
