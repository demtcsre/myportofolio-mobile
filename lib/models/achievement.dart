import 'package:json_annotation/json_annotation.dart';

part 'achievement.g.dart';

/// Portfolio achievement synchronized with `AchievementSerializer` in Django.
///
/// Read-only star fields from the API are ignored.
@JsonSerializable(fieldRename: FieldRename.snake)
class Achievement {
  const Achievement({
    required this.title,
    required this.awardedAt,
    this.organizer = '',
    this.certificate,
    this.id,
  });

  factory Achievement.fromJson(Map<String, dynamic> json) =>
      _$AchievementFromJson(json);

  // Django generates the UUID, so it is never sent in a POST body.
  @JsonKey(includeToJson: false)
  final String? id;
  final String title;
  @JsonKey(defaultValue: '')
  final String organizer;
  // DateField DRF hanya menerima "YYYY-MM-DD", bukan ISO datetime lengkap.
  @JsonKey(toJson: _dateToJson)
  final DateTime awardedAt;
  // URLField null=True: kosong dikirim sebagai null, bukan "".
  final String? certificate;

  Map<String, dynamic> toJson() => _$AchievementToJson(this);
}

String _dateToJson(DateTime date) => date.toIso8601String().substring(0, 10);
