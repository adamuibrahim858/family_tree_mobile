import 'package:flutter/foundation.dart';

@immutable
class FamilyHistory {
  final int id;
  final int? personId;
  final String title;
  final String content;
  final String? image;
  final String? periodStart;
  final String? periodEnd;
  final String? status;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  const FamilyHistory({
    required this.id,
    this.personId,
    required this.title,
    required this.content,
    this.image,
    this.periodStart,
    this.periodEnd,
    this.status,
    this.createdAt,
    this.updatedAt,
  });

  String get yearLabel {
    if (periodStart != null && periodStart!.length >= 4) {
      return periodStart!.substring(0, 4);
    }
    return 'Legacy';
  }

  factory FamilyHistory.fromJson(Map<String, dynamic> json) {
    return FamilyHistory(
      id: (json['id'] as num?)?.toInt() ?? 0,
      personId: (json['person_id'] as num?)?.toInt(),
      title: json['title'] as String? ?? '',
      content: json['content'] as String? ?? '',
      image: json['image'] as String?,
      periodStart: json['period_start'] as String?,
      periodEnd: json['period_end'] as String?,
      status: json['status'] as String?,
      createdAt: json['created_at'] is String
          ? DateTime.tryParse(json['created_at'] as String)
          : null,
      updatedAt: json['updated_at'] is String
          ? DateTime.tryParse(json['updated_at'] as String)
          : null,
    );
  }
}
