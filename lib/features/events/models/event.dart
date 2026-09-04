import 'package:flutter/foundation.dart';

@immutable
class EventCreator {
  final int id;
  final String name;
  final String email;

  const EventCreator({
    required this.id,
    required this.name,
    required this.email,
  });

  factory EventCreator.fromJson(Map<String, dynamic> json) {
    return EventCreator(
      id: json['id'] as int,
      name: json['name'] as String? ?? '',
      email: json['email'] as String? ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'email': email,
    };
  }
}

@immutable
class RsvpSummary {
  final int attending;
  final int maybe;
  final int declined;
  final int total;

  const RsvpSummary({
    required this.attending,
    required this.maybe,
    required this.declined,
    required this.total,
  });

  factory RsvpSummary.fromJson(Map<String, dynamic> json) {
    return RsvpSummary(
      attending: json['attending'] as int? ?? 0,
      maybe: json['maybe'] as int? ?? 0,
      declined: json['declined'] as int? ?? 0,
      total: json['total'] as int? ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'attending': attending,
      'maybe': maybe,
      'declined': declined,
      'total': total,
    };
  }
}

@immutable
class Event {
  final int id;
  final String title;
  final String type;
  final String? description;
  final DateTime startsAt;
  final DateTime? endsAt;
  final String? location;
  final String status;
  final int? createdBy;
  final EventCreator? creator;
  final RsvpSummary? rsvpSummary;
  final String? userRsvpStatus;
  final List<dynamic> participants;
  final DateTime createdAt;
  final DateTime updatedAt;

  const Event({
    required this.id,
    required this.title,
    required this.type,
    this.description,
    required this.startsAt,
    this.endsAt,
    this.location,
    required this.status,
    this.createdBy,
    this.creator,
    this.rsvpSummary,
    this.userRsvpStatus,
    this.participants = const [],
    required this.createdAt,
    required this.updatedAt,
  });

  factory Event.fromJson(Map<String, dynamic> json) {
    DateTime parseDate(dynamic value) {
      if (value is String) {
        return DateTime.parse(value);
      }
      if (value is DateTime) {
        return value;
      }
      return DateTime.now();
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

    return Event(
      id: json['id'] as int,
      title: json['title'] as String? ?? '',
      type: json['type'] as String? ?? 'other',
      description: json['description'] as String?,
      startsAt: parseDate(json['starts_at']),
      endsAt: parseNullableDate(json['ends_at']),
      location: json['location'] as String?,
      status: json['status'] as String? ?? 'scheduled',
      createdBy: json['created_by'] as int?,
      creator: json['creator'] != null && json['creator'] is Map<String, dynamic>
          ? EventCreator.fromJson(json['creator'] as Map<String, dynamic>)
          : null,
      rsvpSummary: json['rsvp_summary'] != null && json['rsvp_summary'] is Map<String, dynamic>
          ? RsvpSummary.fromJson(json['rsvp_summary'] as Map<String, dynamic>)
          : null,
      userRsvpStatus: json['user_rsvp_status'] as String?,
      participants: json['participants'] is List ? json['participants'] as List : const [],
      createdAt: parseDate(json['created_at']),
      updatedAt: parseDate(json['updated_at']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'type': type,
      'description': description,
      'starts_at': startsAt.toIso8601String(),
      'ends_at': endsAt?.toIso8601String(),
      'location': location,
      'status': status,
      'created_by': createdBy,
      'creator': creator?.toJson(),
      'rsvp_summary': rsvpSummary?.toJson(),
      'user_rsvp_status': userRsvpStatus,
      'participants': participants,
      'created_at': createdAt.toIso8601String(),
      'updated_at': updatedAt.toIso8601String(),
    };
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is Event &&
          runtimeType == other.runtimeType &&
          id == other.id &&
          title == other.title &&
          type == other.type &&
          description == other.description &&
          startsAt == other.startsAt &&
          endsAt == other.endsAt &&
          location == other.location &&
          status == other.status &&
          createdBy == other.createdBy &&
          userRsvpStatus == other.userRsvpStatus &&
          createdAt == other.createdAt &&
          updatedAt == other.updatedAt;

  @override
  int get hashCode =>
      id.hashCode ^
      title.hashCode ^
      type.hashCode ^
      description.hashCode ^
      startsAt.hashCode ^
      endsAt.hashCode ^
      location.hashCode ^
      status.hashCode ^
      createdBy.hashCode ^
      userRsvpStatus.hashCode ^
      createdAt.hashCode ^
      updatedAt.hashCode;
}
