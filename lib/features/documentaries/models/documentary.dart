import 'dart:convert';
import 'package:flutter/foundation.dart';

@immutable
class Documentary {
  final int id;
  final int? personId;
  final String title;
  final String? content;
  final List<String> photos;
  final String? videoUrl;
  final String? document;
  final String? publishedDate;
  final String? status;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  const Documentary({
    required this.id,
    this.personId,
    required this.title,
    this.content,
    this.photos = const [],
    this.videoUrl,
    this.document,
    this.publishedDate,
    this.status,
    this.createdAt,
    this.updatedAt,
  });

  /// Returns the first photo URL if available, or null.
  String? get effectiveCoverPhoto {
    if (photos.isNotEmpty) return photos.first;
    return null;
  }

  /// True when a non-empty video URL is present.
  bool get hasVideo => videoUrl != null && videoUrl!.trim().isNotEmpty;

  factory Documentary.fromJson(Map<String, dynamic> json) {
    List<String> parsePhotos(dynamic value) {
      if (value == null) return const [];
      if (value is List) {
        return value.map((item) => item.toString()).toList();
      }
      if (value is String && value.isNotEmpty) {
        try {
          final decoded = jsonDecode(value);
          if (decoded is List) {
            return decoded.map((item) => item.toString()).toList();
          }
        } catch (_) {
          return [value];
        }
      }
      return const [];
    }

    DateTime? parseNullableDate(dynamic value) {
      if (value == null) return null;
      if (value is String) return DateTime.tryParse(value);
      if (value is DateTime) return value;
      return null;
    }

    int parseId(dynamic value) {
      if (value is int) return value;
      if (value is String) return int.tryParse(value) ?? 0;
      return 0;
    }

    int? parseNullableInt(dynamic value) {
      if (value == null) return null;
      if (value is int) return value;
      if (value is String) return int.tryParse(value);
      return null;
    }

    return Documentary(
      id: parseId(json['id']),
      personId: parseNullableInt(json['person_id']),
      title: json['title'] as String? ?? '',
      content: json['content'] as String?,
      photos: parsePhotos(json['photos']),
      videoUrl: json['video_url'] as String?,
      document: json['document'] as String?,
      publishedDate: json['published_date'] as String?,
      status: json['status'] as String?,
      createdAt: parseNullableDate(json['created_at']),
      updatedAt: parseNullableDate(json['updated_at']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'person_id': personId,
      'title': title,
      'content': content,
      'photos': photos,
      'video_url': videoUrl,
      'document': document,
      'published_date': publishedDate,
      'status': status,
      'created_at': createdAt?.toIso8601String(),
      'updated_at': updatedAt?.toIso8601String(),
    };
  }

  /// Builds the request payload for POST / PUT matching Laravel StoreDocumentaryRequest.
  Map<String, dynamic> toRequestBody() {
    return {
      if (personId != null) 'person_id': personId,
      'title': title,
      if (content != null) 'content': content,
      'photos': photos,
      if (videoUrl != null && videoUrl!.trim().isNotEmpty) 'video_url': videoUrl,
      if (document != null && document!.trim().isNotEmpty) 'document': document,
      if (publishedDate != null && publishedDate!.trim().isNotEmpty)
        'published_date': publishedDate,
      if (status != null) 'status': status,
    };
  }

  Documentary copyWith({
    int? id,
    int? personId,
    String? title,
    String? content,
    List<String>? photos,
    String? videoUrl,
    String? document,
    String? publishedDate,
    String? status,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return Documentary(
      id: id ?? this.id,
      personId: personId ?? this.personId,
      title: title ?? this.title,
      content: content ?? this.content,
      photos: photos ?? this.photos,
      videoUrl: videoUrl ?? this.videoUrl,
      document: document ?? this.document,
      publishedDate: publishedDate ?? this.publishedDate,
      status: status ?? this.status,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is Documentary &&
          runtimeType == other.runtimeType &&
          id == other.id &&
          personId == other.personId &&
          title == other.title &&
          content == other.content &&
          listEquals(photos, other.photos) &&
          videoUrl == other.videoUrl &&
          document == other.document &&
          publishedDate == other.publishedDate &&
          status == other.status &&
          createdAt == other.createdAt &&
          updatedAt == other.updatedAt;

  @override
  int get hashCode =>
      id.hashCode ^
      personId.hashCode ^
      title.hashCode ^
      content.hashCode ^
      Object.hashAll(photos) ^
      videoUrl.hashCode ^
      document.hashCode ^
      publishedDate.hashCode ^
      status.hashCode ^
      createdAt.hashCode ^
      updatedAt.hashCode;
}
