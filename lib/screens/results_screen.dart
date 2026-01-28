import 'package:flutter/material.dart';
import 'package:what_am_i_eating/widgets/glass_widgets.dart';

class ResultsScreen extends StatelessWidget {
  final Map<String, dynamic> data;

  const ResultsScreen({super.key, required this.data});

  @override
  Widget build(BuildContext context) {
    final foodName = data['food_name'] ?? 'Unknown Food';
    final calories = data['calories']?.toString() ?? 'N/A';
    final score = data['score']?.toString() ?? '?';
    final String summary = data['summary']?.toString() ?? '';
    final ingredients = List<String>.from(data['ingredients'] ?? []);
    final macros = data['macros'] as Map<String, dynamic>? ?? {};

    return GlassScaffold(
      appBar: AppBar(
        title: const Text('Results', style: TextStyle(color: Colors.white)),
        backgroundColor: Colors.transparent,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Header Card
            // Header Card
            GlassContainer(
              child: Column(
                children: [
                  Text(
                    foodName,
                    style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: Theme.of(context).colorScheme.primary,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  if (data['category'] != null) ...[
                    const SizedBox(height: 4),
                    Text(
                      data['category'].toString(),
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        fontStyle: FontStyle.italic,
                        color: Colors.black54,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ],
                  const SizedBox(height: 8),
                  Text(
                    '$calories Calories',
                    style: Theme.of(
                      context,
                    ).textTheme.titleLarge?.copyWith(color: Colors.black87),
                  ),
                  const SizedBox(height: 16),
                  CircleAvatar(
                    radius: 35,
                    backgroundColor: _getScoreColor(data['score']),
                    child: RichText(
                      text: TextSpan(
                        children: [
                          TextSpan(
                            text: score,
                            style: const TextStyle(
                              fontSize: 28,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                          const TextSpan(
                            text: '/10',
                            style: TextStyle(
                              fontSize: 14,
                              color: Colors.white70,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Nutritional Score',
                    style: TextStyle(color: Colors.black54),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),

            // Macros
            GlassContainer(
              child: Column(
                children: [
                  Text(
                    'Nutritional Info',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Wrap(
                    alignment: WrapAlignment.spaceAround,
                    spacing: 20,
                    runSpacing: 16,
                    children: macros.entries.map((entry) {
                      return _buildMacroItem(entry.key, entry.value.toString());
                    }).toList(),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),

            // Summary
            Text(
              'Summary',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 8),
            ...summary
                .split('. ')
                .where((s) => s.isNotEmpty)
                .map(
                  (sentence) => Padding(
                    padding: const EdgeInsets.only(bottom: 4.0),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text('• ', style: TextStyle(color: Colors.white)),
                        Expanded(
                          child: Text(
                            sentence.trim().endsWith('.')
                                ? sentence.trim()
                                : '${sentence.trim()}.',
                            style: const TextStyle(color: Colors.white),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
            const SizedBox(height: 16),

            // Ingredients
            GlassContainer(
              child: Column(
                children: [
                  Text(
                    'Ingredients',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Wrap(
                    spacing: 8.0,
                    runSpacing: 4.0,
                    alignment: WrapAlignment.center,
                    children: ingredients
                        .map(
                          (ing) => Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 10,
                              vertical: 6,
                            ),
                            decoration: BoxDecoration(
                              border: Border.all(color: Colors.black12),
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Text(
                              ing,
                              style: const TextStyle(color: Colors.black87),
                            ),
                          ),
                        )
                        .toList(),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: () {
                Navigator.of(context).popUntil(ModalRoute.withName('/home'));
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.white.withOpacity(0.9),
                foregroundColor: Colors.black87,
              ),
              child: const Text('Scan Another'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMacroItem(String label, String value) {
    return Column(
      children: [
        Text(
          value,
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
        ),
        Text(
          label.toUpperCase(),
          style: const TextStyle(color: Colors.black54, fontSize: 12),
        ),
      ],
    );
  }

  Color _getScoreColor(dynamic scoreVal) {
    if (scoreVal == null) return Colors.grey;
    int score = int.tryParse(scoreVal.toString()) ?? 0;
    if (score >= 8) return Colors.green;
    if (score >= 5) return Colors.orange;
    return Colors.red;
  }
}
