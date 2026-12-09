import 'package:flutter/foundation.dart';

@immutable
class SystemNotification {
  final int id;
  final int? userId;
  final int? personId;
  final String title;
  final String body;
  final Map<String, dynamic>? data;
  final String status; // 'unread' | 'read'
  final DateTime? readAt;
  final DateTime? createdAt;

  const SystemNotification({
    required this.id,
    this.userId,
    this.personId,
    required this.title,
    required this.body,
    this.data,
    this.status = 'unread',
    this.readAt,
    this.createdAt,
  });

  bool get isRead => status.toLowerCase() == 'read';

  SystemNotification copyWith({String? status, DateTime? readAt}) {
    return SystemNotification(
      id: id,
      userId: userId,
      personId: personId,
      title: title,
      body: body,
      data: data,
      status: status ?? this.status,
      readAt: readAt ?? this.readAt,
      createdAt: createdAt,
    );
  }

  factory SystemNotification.fromJson(Map<String, dynamic> json) {
    return SystemNotification(
      id: (json['id'] as num?)?.toInt() ?? 0,
      userId: (json['user_id'] as num?)?.toInt(),
      personId: (json['person_id'] as num?)?.toInt(),
      title: json['title'] as String? ?? '',
      body: json['body'] as String? ?? '',
      data: json['data'] is Map<String, dynamic>
          ? json['data'] as Map<String, dynamic>
          : null,
      status: json['status'] as String? ?? 'unread',
      readAt: json['read_at'] is String
          ? DateTime.tryParse(json['read_at'] as String)
          : null,
      createdAt: json['created_at'] is String
          ? DateTime.tryParse(json['created_at'] as String)
          : null,
    );
  }
}
