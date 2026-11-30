import 'package:json_annotation/json_annotation.dart';

part 'experience.g.dart';

/// Portfolio experience synchronized with `ExperienceSerializer` in Django.
@JsonSerializable(fieldRename: FieldRename.snake)
class Experience {
  const Experience({
    required this.title,
    required this.startedAt,
    required this.description,
    required this.category,
    this.organization = '',
    this.categoryDisplay = '',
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
  final String description;
  // Key pilihan (misalnya "full-time"), bukan labelnya.
  @JsonKey(defaultValue: 'full-time')
  final String category;
  // Label kategori dari server (read-only), tidak dikirim saat POST.
  @JsonKey(includeToJson: false, defaultValue: '')
  final String categoryDisplay;
  // URLField null=True: kosong dikirim sebagai null, bukan "".
  final String? thumbnail;
  // DateField DRF hanya menerima "YYYY-MM-DD", bukan ISO datetime lengkap.
  @JsonKey(toJson: _dateToJson)
  final DateTime startedAt;
  @JsonKey(toJson: _dateToJsonOrNull)
  final DateTime? endedAt;

  Map<String, dynamic> toJson() => _$ExperienceToJson(this);
}

String _dateToJson(DateTime date) => date.toIso8601String().substring(0, 10);

String? _dateToJsonOrNull(DateTime? date) =>
    date == null ? null : _dateToJson(date);
