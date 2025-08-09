import 'package:go_router/go_router.dart';
import '../features/lessons/ui/lesson_list_screen.dart';
import '../features/lessons/ui/lesson_detail_screen.dart';
import '../features/quizzes/ui/quiz_screen.dart';
import '../features/quickfind/ui/quick_find_screen.dart';

final appRouter = GoRouter(
  routes: [
    GoRoute(path: '/', builder: (_, __) => const LessonListScreen()),
    GoRoute(path: '/lesson/:slug', builder: (_, s) => LessonDetailScreen(slug: s.pathParameters['slug']!)),
    GoRoute(path: '/quiz/:id', builder: (_, s) => QuizScreen(id: s.pathParameters['id']!)),
    GoRoute(path: '/quickfind', builder: (_, __) => const QuickFindScreen()),
  ],
);
