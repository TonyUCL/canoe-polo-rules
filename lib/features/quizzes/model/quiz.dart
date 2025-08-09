import 'package:freezed_annotation/freezed_annotation.dart';
import '../../rules/model/rule_ref.dart';
part 'quiz.freezed.dart';
part 'quiz.g.dart';

@freezed
class QuizItem with _$QuizItem {
  const factory QuizItem({
    required String prompt,
    required List<String> choices,
    required int correctIndex,
    RuleRef? ruleRef,
  }) = _QuizItem;

  factory QuizItem.fromJson(Map<String, dynamic> json) => _$QuizItemFromJson(json);
}

@freezed
class Quiz with _$Quiz {
  const factory Quiz({
    required String id,
    @Default([]) List<QuizItem> items,
    String? difficulty,
  }) = _Quiz;

  factory Quiz.fromJson(Map<String, dynamic> json) => _$QuizFromJson(json);
}
