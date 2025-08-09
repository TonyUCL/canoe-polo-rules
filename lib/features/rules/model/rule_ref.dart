import 'package:freezed_annotation/freezed_annotation.dart';
part 'rule_ref.freezed.dart';
part 'rule_ref.g.dart';

@freezed
class RuleRef with _$RuleRef {
  const factory RuleRef({
    required String rule,   // e.g. "Section 27"
    String? clause,         // e.g. "27.3 (b)"
    int? pdfPage,
    String? anchor,         // deep-link id
  }) = _RuleRef;

  factory RuleRef.fromJson(Map<String, dynamic> json) => _$RuleRefFromJson(json);
}
