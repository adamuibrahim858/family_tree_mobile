import 'dart:convert';
import 'package:flutter/foundation.dart';

@immutable
class Gallery {
  final int id;
  final int? personId;
  final String title;
  final String? description;
  final List<String> photos;
  final String? coverPhoto;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  const Gallery({
    required this.id,
    this.personId,
    required this.title,
    this.description,
    this.photos = const [],
    this.coverPhoto,
    this.createdAt,
    this.updatedAt,
  });

  /// Returns cover photo or falls back to the first photo if available.
  String? get effectiveCoverPhoto {
    if (coverPhoto != null && coverPhoto!.trim().isNotEmpty) {
      return coverPhoto;
    }
    if (photos.isNotEmpty) {
      return photos.first;
    }
    return null;
  }

  factory Gallery.fromJson(Map<String, dynamic> json) {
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
      if (value is String) {
        return DateTime.tryParse(value);
      }
      if (value is DateTime) {
        return value;
      }
      return null;
    }

    int parseId(dynamic value) {
      if (value is int) return value;
      if (value is String) {
        final parsed = int.tryParse(value);
        if (parsed != null) return parsed;
      }
      return 0;
    }

    return Gallery(
      id: parseId(json['id']),
      personId: json['person_id'] != null ? parseId(json['person_id']) : null,
      title: json['title'] as String? ?? '',
      description: json['description'] as String?,
      photos: parsePhotos(json['photos']),
      coverPhoto: json['cover_photo'] as String?,
      createdAt: parseNullableDate(json['created_at']),
      updatedAt: parseNullableDate(json['updated_at']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'person_id': personId,
      'title': title,
      'description': description,
      'photos': photos,
      'cover_photo': coverPhoto,
      'created_at': createdAt?.toIso8601String(),
      'updated_at': updatedAt?.toIso8601String(),
    };
  }

  Gallery copyWith({
    int? id,
    int? personId,
    String? title,
    String? description,
    List<String>? photos,
    String? coverPhoto,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return Gallery(
      id: id ?? this.id,
      personId: personId ?? this.personId,
      title: title ?? this.title,
      description: description ?? this.description,
      photos: photos ?? this.photos,
      coverPhoto: coverPhoto ?? this.coverPhoto,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is Gallery &&
          runtimeType == other.runtimeType &&
          id == other.id &&
          personId == other.personId &&
          title == other.title &&
          description == other.description &&
          listEquals(photos, other.photos) &&
          coverPhoto == other.coverPhoto &&
          createdAt == other.createdAt &&
          updatedAt == other.updatedAt;

  @override
  int get hashCode =>
      id.hashCode ^
      personId.hashCode ^
      title.hashCode ^
      description.hashCode ^
      Object.hashAll(photos) ^
      coverPhoto.hashCode ^
      createdAt.hashCode ^
      updatedAt.hashCode;
}
