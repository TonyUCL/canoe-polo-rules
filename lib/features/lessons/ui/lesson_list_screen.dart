import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../data/lesson_repo.dart';

class LessonListScreen extends ConsumerWidget {
  const LessonListScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final lessonsAsync = ref.watch(lessonListProvider);
    return Scaffold(
      appBar: AppBar(title: const Text('Learn Canoe Polo')),
      body: lessonsAsync.when(
        data: (lessons) => ListView.separated(
          padding: const EdgeInsets.all(16),
          itemCount: lessons.length,
          separatorBuilder: (_, __) => const SizedBox(height: 8),
          itemBuilder: (context, i) {
            final l = lessons[i];
            return Card(
              child: ListTile(
                title: Text(l.title),
                subtitle: l.summary != null ? Text(l.summary!) : null,
                onTap: () => Navigator.of(context).pushNamed('/lesson/${l.slug}'),
              ),
            );
          },
        ),
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text('Error: $e')),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => Navigator.of(context).pushNamed('/quickfind'),
        label: const Text('Quick Find'),
        icon: const Icon(Icons.search),
      ),
    );
  }
}
