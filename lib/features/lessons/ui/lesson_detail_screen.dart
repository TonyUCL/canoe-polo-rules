import 'package:flutter/material.dart';
import 'package:flutter_markdown/flutter_markdown.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../rules/model/rule_ref.dart';
import '../data/lesson_repo.dart';

class LessonDetailScreen extends ConsumerWidget {
  final String slug;
  const LessonDetailScreen({super.key, required this.slug});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final asyncLesson = ref.watch(lessonProvider(slug));
    return Scaffold(
      appBar: AppBar(title: Text(slug)),
      body: asyncLesson.when(
        data: (lesson) => ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Text(lesson.title, style: Theme.of(context).textTheme.headlineSmall),
            if (lesson.summary != null) Padding(
              padding: const EdgeInsets.only(top: 8.0),
              child: Text(lesson.summary!),
            ),
            const SizedBox(height: 16),
            if (lesson.bodyHtml != null) MarkdownBody(data: lesson.bodyHtml!),
            const SizedBox(height: 24),
            if (lesson.ruleRefs.isNotEmpty) ...[
              Text('Rule references', style: Theme.of(context).textTheme.titleMedium),
              const SizedBox(height: 8),
              ...lesson.ruleRefs.map((r) => _RuleRefTile(ref: r)),
            ],
          ],
        ),
        error: (e, _) => Center(child: Text('Error: $e')),
        loading: () => const Center(child: CircularProgressIndicator()),
      ),
    );
  }
}

class _RuleRefTile extends StatelessWidget {
  const _RuleRefTile({required this.ref});
  final RuleRef ref;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      title: Text('${ref.rule}${ref.clause != null ? ' • ${ref.clause}' : ''}'),
      trailing: const Icon(Icons.open_in_new),
      onTap: () {
        // TODO: remote-config this URL
        final pdfUrl = Uri.parse('https://example.com/icf_canoe_polo_rules_2025.pdf#page=${ref.pdfPage ?? 1}');
        launchUrl(pdfUrl, mode: LaunchMode.externalApplication);
      },
    );
  }
}
