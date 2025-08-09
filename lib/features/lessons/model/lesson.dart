import 'package:freezed_annotation/freezed_annotation.dart';
import '../../rules/model/rule_ref.dart';
part 'lesson.freezed.dart';
part 'lesson.g.dart';

@freezed
class Lesson with _$Lesson {
  const factory Lesson({
    required String slug,
    required String title,
    String? summary,
    String? bodyHtml,                 // render with flutter_markdown
    @Default([]) List<RuleRef> ruleRefs,
    @Default([]) List<Map<String, dynamic>> media, // {type: 'gif/video/image', url, thumb}
    @Default([]) List<String> quizIds,
  }) = _Lesson;

  factory Lesson.fromJson(Map<String, dynamic> json) => _$LessonFromJson(json);
}
