import 'package:flutter/material.dart';

class QuickFindScreen extends StatefulWidget {
  const QuickFindScreen({super.key});

  @override
  State<QuickFindScreen> createState() => _QuickFindScreenState();
}

class _QuickFindScreenState extends State<QuickFindScreen> {
  final controller = TextEditingController();
  final faqs = const [
    {'q': 'Ball over end line off attacker?', 'a': 'Goal throw to defenders.'},
    {'q': 'Illegal front tackle?', 'a': 'Yes, only side/rear contact allowed when legal.'},
    {'q': 'What starts the game?', 'a': 'Throw-off with both teams on goal lines.'},
  ];
  String query = '';

  @override
  Widget build(BuildContext context) {
    final results = faqs.where((f) => f['q']!.toLowerCase().contains(query.toLowerCase())).toList();
    return Scaffold(
      appBar: AppBar(title: const Text('Quick Find')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: controller,
              decoration: const InputDecoration(labelText: 'Search questions', prefixIcon: Icon(Icons.search)),
              onChanged: (v) => setState(() => query = v),
            ),
            const SizedBox(height: 16),
            Expanded(
              child: ListView.separated(
                itemCount: results.length,
                separatorBuilder: (_, __) => const Divider(height: 1),
                itemBuilder: (context, i) => ListTile(
                  title: Text(results[i]['q']!),
                  subtitle: Text(results[i]['a']!),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
