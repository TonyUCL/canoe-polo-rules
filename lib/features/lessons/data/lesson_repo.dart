import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../model/lesson.dart';

final lessonRepoProvider = Provider((ref) => LessonRepository(FirebaseFirestore.instance));

final lessonListProvider = StreamProvider<List<Lesson>>((ref) {
  final repo = ref.watch(lessonRepoProvider);
  return repo.watchLessons();
});

final lessonProvider = StreamProvider.family<Lesson, String>((ref, slug) {
  final repo = ref.watch(lessonRepoProvider);
  return repo.watchLesson(slug);
});

class LessonRepository {
  LessonRepository(this._db);
  final FirebaseFirestore _db;

  Stream<List<Lesson>> watchLessons() => _db
      .collection('lessons')
      .orderBy('title')
      .snapshots()
      .map((s) => s.docs.map((d) => Lesson.fromJson(d.data())).toList());

  Stream<Lesson> watchLesson(String slug) => _db
      .collection('lessons')
      .where('slug', isEqualTo: slug)
      .limit(1)
      .snapshots()
      .map((s) => Lesson.fromJson(s.docs.first.data()));
}
