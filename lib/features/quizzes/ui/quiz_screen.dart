import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../data/quiz_repo.dart';

class QuizScreen extends ConsumerStatefulWidget {
  final String id;
  const QuizScreen({super.key, required this.id});

  @override
  ConsumerState<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends ConsumerState<QuizScreen> {
  int index = 0;
  int? picked;

  @override
  Widget build(BuildContext context) {
    final quizAsync = ref.watch(quizProvider(widget.id));
    return Scaffold(
      appBar: AppBar(title: const Text('Quiz')),
      body: quizAsync.when(
        data: (quiz) {
          final item = quiz.items[index];
          return Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(item.prompt, style: Theme.of(context).textTheme.titleLarge),
                const SizedBox(height: 12),
                ...List.generate(item.choices.length, (i) {
                  final isCorrect = i == item.correctIndex;
                  final chosen = picked == i;
                  return Card(
                    child: ListTile(
                      title: Text(item.choices[i]),
                      onTap: picked == null ? () => setState(() => picked = i) : null,
                      trailing: picked != null && (chosen || (isCorrect && chosen==false))
                        ? Icon(isCorrect ? Icons.check : Icons.close)
                        : null,
                    ),
                  );
                }),
                const Spacer(),
                FilledButton(
                  onPressed: picked == null ? null : () {
                    if (index < quiz.items.length - 1) {
                      setState(() { index++; picked = null; });
                    } else {
                      Navigator.of(context).pop();
                    }
                  },
                  child: Text(index < quiz.items.length - 1 ? 'Next' : 'Finish'),
                )
              ],
            ),
          );
        },
        error: (e, _) => Center(child: Text('Error: $e')),
        loading: () => const Center(child: CircularProgressIndicator()),
      ),
    );
  }
}
