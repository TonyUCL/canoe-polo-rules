import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../model/quiz.dart';

final quizRepoProvider = Provider((ref) => QuizRepository(FirebaseFirestore.instance));

final quizProvider = StreamProvider.family<Quiz, String>((ref, id) {
  final repo = ref.watch(quizRepoProvider);
  return repo.watchQuiz(id);
});

class QuizRepository {
  QuizRepository(this._db);
  final FirebaseFirestore _db;

  Stream<Quiz> watchQuiz(String id) => _db
      .collection('quizzes')
      .doc(id)
      .snapshots()
      .map((s) => Quiz.fromJson(s.data()!..putIfAbsent('id', () => s.id)));
}
