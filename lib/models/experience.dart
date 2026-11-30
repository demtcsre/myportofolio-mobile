import 'package:json_annotation/json_annotation.dart';

part 'experience.g.dart';

/// Portfolio Experience synchronized with `ExperienceSerializer` in Django.
///
/// Read-only star fields from the API are ignored.
@JsonSerializable(fieldRename: FieldRename.snake)
class Experience {
  const Experience({
    required this.title,
    required this.startedAt,
    required this.description,
    required this.category,
    this.organization = '',
    this.thumbnail,
    this.endedAt,
    this.id,
  });

  factory Experience.fromJson(Map<String, dynamic> json) =>
      _$ExperienceFromJson(json);

  // Django generates the UUID, so it is never sent in a POST body.
  @JsonKey(includeToJson: false)
  final String? id;
  final String title;
  @JsonKey(defaultValue: '')
  final String organization;
  // DateField DRF hanya menerima "YYYY-MM-DD", bukan ISO datetime lengkap.
  final String description;
  @JsonKey(defaultValue: 'full-time')
  final String category;
  final String? thumbnail;
  @JsonKey(toJson: _dateToJson)
  final DateTime startedAt;
  @JsonKey(toJson: _dateToJsonOrNull)
  final DateTime? endedAt;

  Map<String, dynamic> toJson() => _$ExperienceToJson(this);
}

String _dateToJson(DateTime date) => date.toIso8601String().substring(0, 10);
String? _dateToJsonOrNull(DateTime? d) => d == null ? null : _dateToJson(d);