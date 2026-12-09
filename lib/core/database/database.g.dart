// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'database.dart';

// ignore_for_file: type=lint
class $EventsTable extends Events with TableInfo<$EventsTable, EventData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $EventsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
    'title',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _typeMeta = const VerificationMeta('type');
  @override
  late final GeneratedColumn<String> type = GeneratedColumn<String>(
    'type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _descriptionMeta = const VerificationMeta(
    'description',
  );
  @override
  late final GeneratedColumn<String> description = GeneratedColumn<String>(
    'description',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _startsAtMeta = const VerificationMeta(
    'startsAt',
  );
  @override
  late final GeneratedColumn<DateTime> startsAt = GeneratedColumn<DateTime>(
    'starts_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _endsAtMeta = const VerificationMeta('endsAt');
  @override
  late final GeneratedColumn<DateTime> endsAt = GeneratedColumn<DateTime>(
    'ends_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _locationMeta = const VerificationMeta(
    'location',
  );
  @override
  late final GeneratedColumn<String> location = GeneratedColumn<String>(
    'location',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
    'status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _createdByMeta = const VerificationMeta(
    'createdBy',
  );
  @override
  late final GeneratedColumn<int> createdBy = GeneratedColumn<int>(
    'created_by',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _creatorIdMeta = const VerificationMeta(
    'creatorId',
  );
  @override
  late final GeneratedColumn<int> creatorId = GeneratedColumn<int>(
    'creator_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _creatorNameMeta = const VerificationMeta(
    'creatorName',
  );
  @override
  late final GeneratedColumn<String> creatorName = GeneratedColumn<String>(
    'creator_name',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _creatorEmailMeta = const VerificationMeta(
    'creatorEmail',
  );
  @override
  late final GeneratedColumn<String> creatorEmail = GeneratedColumn<String>(
    'creator_email',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _attendingCountMeta = const VerificationMeta(
    'attendingCount',
  );
  @override
  late final GeneratedColumn<int> attendingCount = GeneratedColumn<int>(
    'attending_count',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _maybeCountMeta = const VerificationMeta(
    'maybeCount',
  );
  @override
  late final GeneratedColumn<int> maybeCount = GeneratedColumn<int>(
    'maybe_count',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _declinedCountMeta = const VerificationMeta(
    'declinedCount',
  );
  @override
  late final GeneratedColumn<int> declinedCount = GeneratedColumn<int>(
    'declined_count',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _totalRsvpMeta = const VerificationMeta(
    'totalRsvp',
  );
  @override
  late final GeneratedColumn<int> totalRsvp = GeneratedColumn<int>(
    'total_rsvp',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _userRsvpStatusMeta = const VerificationMeta(
    'userRsvpStatus',
  );
  @override
  late final GeneratedColumn<String> userRsvpStatus = GeneratedColumn<String>(
    'user_rsvp_status',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _lastSyncedAtMeta = const VerificationMeta(
    'lastSyncedAt',
  );
  @override
  late final GeneratedColumn<DateTime> lastSyncedAt = GeneratedColumn<DateTime>(
    'last_synced_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    title,
    type,
    description,
    startsAt,
    endsAt,
    location,
    status,
    createdBy,
    creatorId,
    creatorName,
    creatorEmail,
    attendingCount,
    maybeCount,
    declinedCount,
    totalRsvp,
    userRsvpStatus,
    createdAt,
    updatedAt,
    lastSyncedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'events';
  @override
  VerificationContext validateIntegrity(
    Insertable<EventData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('type')) {
      context.handle(
        _typeMeta,
        type.isAcceptableOrUnknown(data['type']!, _typeMeta),
      );
    } else if (isInserting) {
      context.missing(_typeMeta);
    }
    if (data.containsKey('description')) {
      context.handle(
        _descriptionMeta,
        description.isAcceptableOrUnknown(
          data['description']!,
          _descriptionMeta,
        ),
      );
    }
    if (data.containsKey('starts_at')) {
      context.handle(
        _startsAtMeta,
        startsAt.isAcceptableOrUnknown(data['starts_at']!, _startsAtMeta),
      );
    } else if (isInserting) {
      context.missing(_startsAtMeta);
    }
    if (data.containsKey('ends_at')) {
      context.handle(
        _endsAtMeta,
        endsAt.isAcceptableOrUnknown(data['ends_at']!, _endsAtMeta),
      );
    }
    if (data.containsKey('location')) {
      context.handle(
        _locationMeta,
        location.isAcceptableOrUnknown(data['location']!, _locationMeta),
      );
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    } else if (isInserting) {
      context.missing(_statusMeta);
    }
    if (data.containsKey('created_by')) {
      context.handle(
        _createdByMeta,
        createdBy.isAcceptableOrUnknown(data['created_by']!, _createdByMeta),
      );
    }
    if (data.containsKey('creator_id')) {
      context.handle(
        _creatorIdMeta,
        creatorId.isAcceptableOrUnknown(data['creator_id']!, _creatorIdMeta),
      );
    }
    if (data.containsKey('creator_name')) {
      context.handle(
        _creatorNameMeta,
        creatorName.isAcceptableOrUnknown(
          data['creator_name']!,
          _creatorNameMeta,
        ),
      );
    }
    if (data.containsKey('creator_email')) {
      context.handle(
        _creatorEmailMeta,
        creatorEmail.isAcceptableOrUnknown(
          data['creator_email']!,
          _creatorEmailMeta,
        ),
      );
    }
    if (data.containsKey('attending_count')) {
      context.handle(
        _attendingCountMeta,
        attendingCount.isAcceptableOrUnknown(
          data['attending_count']!,
          _attendingCountMeta,
        ),
      );
    }
    if (data.containsKey('maybe_count')) {
      context.handle(
        _maybeCountMeta,
        maybeCount.isAcceptableOrUnknown(data['maybe_count']!, _maybeCountMeta),
      );
    }
    if (data.containsKey('declined_count')) {
      context.handle(
        _declinedCountMeta,
        declinedCount.isAcceptableOrUnknown(
          data['declined_count']!,
          _declinedCountMeta,
        ),
      );
    }
    if (data.containsKey('total_rsvp')) {
      context.handle(
        _totalRsvpMeta,
        totalRsvp.isAcceptableOrUnknown(data['total_rsvp']!, _totalRsvpMeta),
      );
    }
    if (data.containsKey('user_rsvp_status')) {
      context.handle(
        _userRsvpStatusMeta,
        userRsvpStatus.isAcceptableOrUnknown(
          data['user_rsvp_status']!,
          _userRsvpStatusMeta,
        ),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    if (data.containsKey('last_synced_at')) {
      context.handle(
        _lastSyncedAtMeta,
        lastSyncedAt.isAcceptableOrUnknown(
          data['last_synced_at']!,
          _lastSyncedAtMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  EventData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return EventData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      )!,
      type: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}type'],
      )!,
      description: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}description'],
      ),
      startsAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}starts_at'],
      )!,
      endsAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}ends_at'],
      ),
      location: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}location'],
      ),
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      )!,
      createdBy: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}created_by'],
      ),
      creatorId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}creator_id'],
      ),
      creatorName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}creator_name'],
      ),
      creatorEmail: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}creator_email'],
      ),
      attendingCount: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}attending_count'],
      )!,
      maybeCount: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}maybe_count'],
      )!,
      declinedCount: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}declined_count'],
      )!,
      totalRsvp: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}total_rsvp'],
      )!,
      userRsvpStatus: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}user_rsvp_status'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
      lastSyncedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}last_synced_at'],
      ),
    );
  }

  @override
  $EventsTable createAlias(String alias) {
    return $EventsTable(attachedDatabase, alias);
  }
}

class EventData extends DataClass implements Insertable<EventData> {
  final int id;
  final String title;
  final String type;
  final String? description;
  final DateTime startsAt;
  final DateTime? endsAt;
  final String? location;
  final String status;
  final int? createdBy;
  final int? creatorId;
  final String? creatorName;
  final String? creatorEmail;
  final int attendingCount;
  final int maybeCount;
  final int declinedCount;
  final int totalRsvp;
  final String? userRsvpStatus;
  final DateTime createdAt;
  final DateTime updatedAt;
  final DateTime? lastSyncedAt;
  const EventData({
    required this.id,
    required this.title,
    required this.type,
    this.description,
    required this.startsAt,
    this.endsAt,
    this.location,
    required this.status,
    this.createdBy,
    this.creatorId,
    this.creatorName,
    this.creatorEmail,
    required this.attendingCount,
    required this.maybeCount,
    required this.declinedCount,
    required this.totalRsvp,
    this.userRsvpStatus,
    required this.createdAt,
    required this.updatedAt,
    this.lastSyncedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['title'] = Variable<String>(title);
    map['type'] = Variable<String>(type);
    if (!nullToAbsent || description != null) {
      map['description'] = Variable<String>(description);
    }
    map['starts_at'] = Variable<DateTime>(startsAt);
    if (!nullToAbsent || endsAt != null) {
      map['ends_at'] = Variable<DateTime>(endsAt);
    }
    if (!nullToAbsent || location != null) {
      map['location'] = Variable<String>(location);
    }
    map['status'] = Variable<String>(status);
    if (!nullToAbsent || createdBy != null) {
      map['created_by'] = Variable<int>(createdBy);
    }
    if (!nullToAbsent || creatorId != null) {
      map['creator_id'] = Variable<int>(creatorId);
    }
    if (!nullToAbsent || creatorName != null) {
      map['creator_name'] = Variable<String>(creatorName);
    }
    if (!nullToAbsent || creatorEmail != null) {
      map['creator_email'] = Variable<String>(creatorEmail);
    }
    map['attending_count'] = Variable<int>(attendingCount);
    map['maybe_count'] = Variable<int>(maybeCount);
    map['declined_count'] = Variable<int>(declinedCount);
    map['total_rsvp'] = Variable<int>(totalRsvp);
    if (!nullToAbsent || userRsvpStatus != null) {
      map['user_rsvp_status'] = Variable<String>(userRsvpStatus);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    if (!nullToAbsent || lastSyncedAt != null) {
      map['last_synced_at'] = Variable<DateTime>(lastSyncedAt);
    }
    return map;
  }

  EventsCompanion toCompanion(bool nullToAbsent) {
    return EventsCompanion(
      id: Value(id),
      title: Value(title),
      type: Value(type),
      description: description == null && nullToAbsent
          ? const Value.absent()
          : Value(description),
      startsAt: Value(startsAt),
      endsAt: endsAt == null && nullToAbsent
          ? const Value.absent()
          : Value(endsAt),
      location: location == null && nullToAbsent
          ? const Value.absent()
          : Value(location),
      status: Value(status),
      createdBy: createdBy == null && nullToAbsent
          ? const Value.absent()
          : Value(createdBy),
      creatorId: creatorId == null && nullToAbsent
          ? const Value.absent()
          : Value(creatorId),
      creatorName: creatorName == null && nullToAbsent
          ? const Value.absent()
          : Value(creatorName),
      creatorEmail: creatorEmail == null && nullToAbsent
          ? const Value.absent()
          : Value(creatorEmail),
      attendingCount: Value(attendingCount),
      maybeCount: Value(maybeCount),
      declinedCount: Value(declinedCount),
      totalRsvp: Value(totalRsvp),
      userRsvpStatus: userRsvpStatus == null && nullToAbsent
          ? const Value.absent()
          : Value(userRsvpStatus),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      lastSyncedAt: lastSyncedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(lastSyncedAt),
    );
  }

  factory EventData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return EventData(
      id: serializer.fromJson<int>(json['id']),
      title: serializer.fromJson<String>(json['title']),
      type: serializer.fromJson<String>(json['type']),
      description: serializer.fromJson<String?>(json['description']),
      startsAt: serializer.fromJson<DateTime>(json['startsAt']),
      endsAt: serializer.fromJson<DateTime?>(json['endsAt']),
      location: serializer.fromJson<String?>(json['location']),
      status: serializer.fromJson<String>(json['status']),
      createdBy: serializer.fromJson<int?>(json['createdBy']),
      creatorId: serializer.fromJson<int?>(json['creatorId']),
      creatorName: serializer.fromJson<String?>(json['creatorName']),
      creatorEmail: serializer.fromJson<String?>(json['creatorEmail']),
      attendingCount: serializer.fromJson<int>(json['attendingCount']),
      maybeCount: serializer.fromJson<int>(json['maybeCount']),
      declinedCount: serializer.fromJson<int>(json['declinedCount']),
      totalRsvp: serializer.fromJson<int>(json['totalRsvp']),
      userRsvpStatus: serializer.fromJson<String?>(json['userRsvpStatus']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
      lastSyncedAt: serializer.fromJson<DateTime?>(json['lastSyncedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'title': serializer.toJson<String>(title),
      'type': serializer.toJson<String>(type),
      'description': serializer.toJson<String?>(description),
      'startsAt': serializer.toJson<DateTime>(startsAt),
      'endsAt': serializer.toJson<DateTime?>(endsAt),
      'location': serializer.toJson<String?>(location),
      'status': serializer.toJson<String>(status),
      'createdBy': serializer.toJson<int?>(createdBy),
      'creatorId': serializer.toJson<int?>(creatorId),
      'creatorName': serializer.toJson<String?>(creatorName),
      'creatorEmail': serializer.toJson<String?>(creatorEmail),
      'attendingCount': serializer.toJson<int>(attendingCount),
      'maybeCount': serializer.toJson<int>(maybeCount),
      'declinedCount': serializer.toJson<int>(declinedCount),
      'totalRsvp': serializer.toJson<int>(totalRsvp),
      'userRsvpStatus': serializer.toJson<String?>(userRsvpStatus),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
      'lastSyncedAt': serializer.toJson<DateTime?>(lastSyncedAt),
    };
  }

  EventData copyWith({
    int? id,
    String? title,
    String? type,
    Value<String?> description = const Value.absent(),
    DateTime? startsAt,
    Value<DateTime?> endsAt = const Value.absent(),
    Value<String?> location = const Value.absent(),
    String? status,
    Value<int?> createdBy = const Value.absent(),
    Value<int?> creatorId = const Value.absent(),
    Value<String?> creatorName = const Value.absent(),
    Value<String?> creatorEmail = const Value.absent(),
    int? attendingCount,
    int? maybeCount,
    int? declinedCount,
    int? totalRsvp,
    Value<String?> userRsvpStatus = const Value.absent(),
    DateTime? createdAt,
    DateTime? updatedAt,
    Value<DateTime?> lastSyncedAt = const Value.absent(),
  }) => EventData(
    id: id ?? this.id,
    title: title ?? this.title,
    type: type ?? this.type,
    description: description.present ? description.value : this.description,
    startsAt: startsAt ?? this.startsAt,
    endsAt: endsAt.present ? endsAt.value : this.endsAt,
    location: location.present ? location.value : this.location,
    status: status ?? this.status,
    createdBy: createdBy.present ? createdBy.value : this.createdBy,
    creatorId: creatorId.present ? creatorId.value : this.creatorId,
    creatorName: creatorName.present ? creatorName.value : this.creatorName,
    creatorEmail: creatorEmail.present ? creatorEmail.value : this.creatorEmail,
    attendingCount: attendingCount ?? this.attendingCount,
    maybeCount: maybeCount ?? this.maybeCount,
    declinedCount: declinedCount ?? this.declinedCount,
    totalRsvp: totalRsvp ?? this.totalRsvp,
    userRsvpStatus: userRsvpStatus.present
        ? userRsvpStatus.value
        : this.userRsvpStatus,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    lastSyncedAt: lastSyncedAt.present ? lastSyncedAt.value : this.lastSyncedAt,
  );
  EventData copyWithCompanion(EventsCompanion data) {
    return EventData(
      id: data.id.present ? data.id.value : this.id,
      title: data.title.present ? data.title.value : this.title,
      type: data.type.present ? data.type.value : this.type,
      description: data.description.present
          ? data.description.value
          : this.description,
      startsAt: data.startsAt.present ? data.startsAt.value : this.startsAt,
      endsAt: data.endsAt.present ? data.endsAt.value : this.endsAt,
      location: data.location.present ? data.location.value : this.location,
      status: data.status.present ? data.status.value : this.status,
      createdBy: data.createdBy.present ? data.createdBy.value : this.createdBy,
      creatorId: data.creatorId.present ? data.creatorId.value : this.creatorId,
      creatorName: data.creatorName.present
          ? data.creatorName.value
          : this.creatorName,
      creatorEmail: data.creatorEmail.present
          ? data.creatorEmail.value
          : this.creatorEmail,
      attendingCount: data.attendingCount.present
          ? data.attendingCount.value
          : this.attendingCount,
      maybeCount: data.maybeCount.present
          ? data.maybeCount.value
          : this.maybeCount,
      declinedCount: data.declinedCount.present
          ? data.declinedCount.value
          : this.declinedCount,
      totalRsvp: data.totalRsvp.present ? data.totalRsvp.value : this.totalRsvp,
      userRsvpStatus: data.userRsvpStatus.present
          ? data.userRsvpStatus.value
          : this.userRsvpStatus,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      lastSyncedAt: data.lastSyncedAt.present
          ? data.lastSyncedAt.value
          : this.lastSyncedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('EventData(')
          ..write('id: $id, ')
          ..write('title: $title, ')
          ..write('type: $type, ')
          ..write('description: $description, ')
          ..write('startsAt: $startsAt, ')
          ..write('endsAt: $endsAt, ')
          ..write('location: $location, ')
          ..write('status: $status, ')
          ..write('createdBy: $createdBy, ')
          ..write('creatorId: $creatorId, ')
          ..write('creatorName: $creatorName, ')
          ..write('creatorEmail: $creatorEmail, ')
          ..write('attendingCount: $attendingCount, ')
          ..write('maybeCount: $maybeCount, ')
          ..write('declinedCount: $declinedCount, ')
          ..write('totalRsvp: $totalRsvp, ')
          ..write('userRsvpStatus: $userRsvpStatus, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('lastSyncedAt: $lastSyncedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    title,
    type,
    description,
    startsAt,
    endsAt,
    location,
    status,
    createdBy,
    creatorId,
    creatorName,
    creatorEmail,
    attendingCount,
    maybeCount,
    declinedCount,
    totalRsvp,
    userRsvpStatus,
    createdAt,
    updatedAt,
    lastSyncedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is EventData &&
          other.id == this.id &&
          other.title == this.title &&
          other.type == this.type &&
          other.description == this.description &&
          other.startsAt == this.startsAt &&
          other.endsAt == this.endsAt &&
          other.location == this.location &&
          other.status == this.status &&
          other.createdBy == this.createdBy &&
          other.creatorId == this.creatorId &&
          other.creatorName == this.creatorName &&
          other.creatorEmail == this.creatorEmail &&
          other.attendingCount == this.attendingCount &&
          other.maybeCount == this.maybeCount &&
          other.declinedCount == this.declinedCount &&
          other.totalRsvp == this.totalRsvp &&
          other.userRsvpStatus == this.userRsvpStatus &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.lastSyncedAt == this.lastSyncedAt);
}

class EventsCompanion extends UpdateCompanion<EventData> {
  final Value<int> id;
  final Value<String> title;
  final Value<String> type;
  final Value<String?> description;
  final Value<DateTime> startsAt;
  final Value<DateTime?> endsAt;
  final Value<String?> location;
  final Value<String> status;
  final Value<int?> createdBy;
  final Value<int?> creatorId;
  final Value<String?> creatorName;
  final Value<String?> creatorEmail;
  final Value<int> attendingCount;
  final Value<int> maybeCount;
  final Value<int> declinedCount;
  final Value<int> totalRsvp;
  final Value<String?> userRsvpStatus;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<DateTime?> lastSyncedAt;
  const EventsCompanion({
    this.id = const Value.absent(),
    this.title = const Value.absent(),
    this.type = const Value.absent(),
    this.description = const Value.absent(),
    this.startsAt = const Value.absent(),
    this.endsAt = const Value.absent(),
    this.location = const Value.absent(),
    this.status = const Value.absent(),
    this.createdBy = const Value.absent(),
    this.creatorId = const Value.absent(),
    this.creatorName = const Value.absent(),
    this.creatorEmail = const Value.absent(),
    this.attendingCount = const Value.absent(),
    this.maybeCount = const Value.absent(),
    this.declinedCount = const Value.absent(),
    this.totalRsvp = const Value.absent(),
    this.userRsvpStatus = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.lastSyncedAt = const Value.absent(),
  });
  EventsCompanion.insert({
    this.id = const Value.absent(),
    required String title,
    required String type,
    this.description = const Value.absent(),
    required DateTime startsAt,
    this.endsAt = const Value.absent(),
    this.location = const Value.absent(),
    required String status,
    this.createdBy = const Value.absent(),
    this.creatorId = const Value.absent(),
    this.creatorName = const Value.absent(),
    this.creatorEmail = const Value.absent(),
    this.attendingCount = const Value.absent(),
    this.maybeCount = const Value.absent(),
    this.declinedCount = const Value.absent(),
    this.totalRsvp = const Value.absent(),
    this.userRsvpStatus = const Value.absent(),
    required DateTime createdAt,
    required DateTime updatedAt,
    this.lastSyncedAt = const Value.absent(),
  }) : title = Value(title),
       type = Value(type),
       startsAt = Value(startsAt),
       status = Value(status),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<EventData> custom({
    Expression<int>? id,
    Expression<String>? title,
    Expression<String>? type,
    Expression<String>? description,
    Expression<DateTime>? startsAt,
    Expression<DateTime>? endsAt,
    Expression<String>? location,
    Expression<String>? status,
    Expression<int>? createdBy,
    Expression<int>? creatorId,
    Expression<String>? creatorName,
    Expression<String>? creatorEmail,
    Expression<int>? attendingCount,
    Expression<int>? maybeCount,
    Expression<int>? declinedCount,
    Expression<int>? totalRsvp,
    Expression<String>? userRsvpStatus,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<DateTime>? lastSyncedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (title != null) 'title': title,
      if (type != null) 'type': type,
      if (description != null) 'description': description,
      if (startsAt != null) 'starts_at': startsAt,
      if (endsAt != null) 'ends_at': endsAt,
      if (location != null) 'location': location,
      if (status != null) 'status': status,
      if (createdBy != null) 'created_by': createdBy,
      if (creatorId != null) 'creator_id': creatorId,
      if (creatorName != null) 'creator_name': creatorName,
      if (creatorEmail != null) 'creator_email': creatorEmail,
      if (attendingCount != null) 'attending_count': attendingCount,
      if (maybeCount != null) 'maybe_count': maybeCount,
      if (declinedCount != null) 'declined_count': declinedCount,
      if (totalRsvp != null) 'total_rsvp': totalRsvp,
      if (userRsvpStatus != null) 'user_rsvp_status': userRsvpStatus,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (lastSyncedAt != null) 'last_synced_at': lastSyncedAt,
    });
  }

  EventsCompanion copyWith({
    Value<int>? id,
    Value<String>? title,
    Value<String>? type,
    Value<String?>? description,
    Value<DateTime>? startsAt,
    Value<DateTime?>? endsAt,
    Value<String?>? location,
    Value<String>? status,
    Value<int?>? createdBy,
    Value<int?>? creatorId,
    Value<String?>? creatorName,
    Value<String?>? creatorEmail,
    Value<int>? attendingCount,
    Value<int>? maybeCount,
    Value<int>? declinedCount,
    Value<int>? totalRsvp,
    Value<String?>? userRsvpStatus,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
    Value<DateTime?>? lastSyncedAt,
  }) {
    return EventsCompanion(
      id: id ?? this.id,
      title: title ?? this.title,
      type: type ?? this.type,
      description: description ?? this.description,
      startsAt: startsAt ?? this.startsAt,
      endsAt: endsAt ?? this.endsAt,
      location: location ?? this.location,
      status: status ?? this.status,
      createdBy: createdBy ?? this.createdBy,
      creatorId: creatorId ?? this.creatorId,
      creatorName: creatorName ?? this.creatorName,
      creatorEmail: creatorEmail ?? this.creatorEmail,
      attendingCount: attendingCount ?? this.attendingCount,
      maybeCount: maybeCount ?? this.maybeCount,
      declinedCount: declinedCount ?? this.declinedCount,
      totalRsvp: totalRsvp ?? this.totalRsvp,
      userRsvpStatus: userRsvpStatus ?? this.userRsvpStatus,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      lastSyncedAt: lastSyncedAt ?? this.lastSyncedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (type.present) {
      map['type'] = Variable<String>(type.value);
    }
    if (description.present) {
      map['description'] = Variable<String>(description.value);
    }
    if (startsAt.present) {
      map['starts_at'] = Variable<DateTime>(startsAt.value);
    }
    if (endsAt.present) {
      map['ends_at'] = Variable<DateTime>(endsAt.value);
    }
    if (location.present) {
      map['location'] = Variable<String>(location.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (createdBy.present) {
      map['created_by'] = Variable<int>(createdBy.value);
    }
    if (creatorId.present) {
      map['creator_id'] = Variable<int>(creatorId.value);
    }
    if (creatorName.present) {
      map['creator_name'] = Variable<String>(creatorName.value);
    }
    if (creatorEmail.present) {
      map['creator_email'] = Variable<String>(creatorEmail.value);
    }
    if (attendingCount.present) {
      map['attending_count'] = Variable<int>(attendingCount.value);
    }
    if (maybeCount.present) {
      map['maybe_count'] = Variable<int>(maybeCount.value);
    }
    if (declinedCount.present) {
      map['declined_count'] = Variable<int>(declinedCount.value);
    }
    if (totalRsvp.present) {
      map['total_rsvp'] = Variable<int>(totalRsvp.value);
    }
    if (userRsvpStatus.present) {
      map['user_rsvp_status'] = Variable<String>(userRsvpStatus.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (lastSyncedAt.present) {
      map['last_synced_at'] = Variable<DateTime>(lastSyncedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('EventsCompanion(')
          ..write('id: $id, ')
          ..write('title: $title, ')
          ..write('type: $type, ')
          ..write('description: $description, ')
          ..write('startsAt: $startsAt, ')
          ..write('endsAt: $endsAt, ')
          ..write('location: $location, ')
          ..write('status: $status, ')
          ..write('createdBy: $createdBy, ')
          ..write('creatorId: $creatorId, ')
          ..write('creatorName: $creatorName, ')
          ..write('creatorEmail: $creatorEmail, ')
          ..write('attendingCount: $attendingCount, ')
          ..write('maybeCount: $maybeCount, ')
          ..write('declinedCount: $declinedCount, ')
          ..write('totalRsvp: $totalRsvp, ')
          ..write('userRsvpStatus: $userRsvpStatus, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('lastSyncedAt: $lastSyncedAt')
          ..write(')'))
        .toString();
  }
}

class $GalleriesTable extends Galleries
    with TableInfo<$GalleriesTable, GalleryData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $GalleriesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _personIdMeta = const VerificationMeta(
    'personId',
  );
  @override
  late final GeneratedColumn<int> personId = GeneratedColumn<int>(
    'person_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
    'title',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _descriptionMeta = const VerificationMeta(
    'description',
  );
  @override
  late final GeneratedColumn<String> description = GeneratedColumn<String>(
    'description',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _coverPhotoMeta = const VerificationMeta(
    'coverPhoto',
  );
  @override
  late final GeneratedColumn<String> coverPhoto = GeneratedColumn<String>(
    'cover_photo',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  late final GeneratedColumnWithTypeConverter<List<String>, String> photos =
      GeneratedColumn<String>(
        'photos',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<List<String>>($GalleriesTable.$converterphotos);
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _lastSyncedAtMeta = const VerificationMeta(
    'lastSyncedAt',
  );
  @override
  late final GeneratedColumn<DateTime> lastSyncedAt = GeneratedColumn<DateTime>(
    'last_synced_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    personId,
    title,
    description,
    coverPhoto,
    photos,
    createdAt,
    updatedAt,
    lastSyncedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'galleries';
  @override
  VerificationContext validateIntegrity(
    Insertable<GalleryData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('person_id')) {
      context.handle(
        _personIdMeta,
        personId.isAcceptableOrUnknown(data['person_id']!, _personIdMeta),
      );
    }
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('description')) {
      context.handle(
        _descriptionMeta,
        description.isAcceptableOrUnknown(
          data['description']!,
          _descriptionMeta,
        ),
      );
    }
    if (data.containsKey('cover_photo')) {
      context.handle(
        _coverPhotoMeta,
        coverPhoto.isAcceptableOrUnknown(data['cover_photo']!, _coverPhotoMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    if (data.containsKey('last_synced_at')) {
      context.handle(
        _lastSyncedAtMeta,
        lastSyncedAt.isAcceptableOrUnknown(
          data['last_synced_at']!,
          _lastSyncedAtMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  GalleryData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return GalleryData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      personId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}person_id'],
      ),
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      )!,
      description: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}description'],
      ),
      coverPhoto: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}cover_photo'],
      ),
      photos: $GalleriesTable.$converterphotos.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}photos'],
        )!,
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      ),
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      ),
      lastSyncedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}last_synced_at'],
      ),
    );
  }

  @override
  $GalleriesTable createAlias(String alias) {
    return $GalleriesTable(attachedDatabase, alias);
  }

  static TypeConverter<List<String>, String> $converterphotos =
      const StringListConverter();
}

class GalleryData extends DataClass implements Insertable<GalleryData> {
  final int id;
  final int? personId;
  final String title;
  final String? description;
  final String? coverPhoto;
  final List<String> photos;
  final DateTime? createdAt;
  final DateTime? updatedAt;
  final DateTime? lastSyncedAt;
  const GalleryData({
    required this.id,
    this.personId,
    required this.title,
    this.description,
    this.coverPhoto,
    required this.photos,
    this.createdAt,
    this.updatedAt,
    this.lastSyncedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    if (!nullToAbsent || personId != null) {
      map['person_id'] = Variable<int>(personId);
    }
    map['title'] = Variable<String>(title);
    if (!nullToAbsent || description != null) {
      map['description'] = Variable<String>(description);
    }
    if (!nullToAbsent || coverPhoto != null) {
      map['cover_photo'] = Variable<String>(coverPhoto);
    }
    {
      map['photos'] = Variable<String>(
        $GalleriesTable.$converterphotos.toSql(photos),
      );
    }
    if (!nullToAbsent || createdAt != null) {
      map['created_at'] = Variable<DateTime>(createdAt);
    }
    if (!nullToAbsent || updatedAt != null) {
      map['updated_at'] = Variable<DateTime>(updatedAt);
    }
    if (!nullToAbsent || lastSyncedAt != null) {
      map['last_synced_at'] = Variable<DateTime>(lastSyncedAt);
    }
    return map;
  }

  GalleriesCompanion toCompanion(bool nullToAbsent) {
    return GalleriesCompanion(
      id: Value(id),
      personId: personId == null && nullToAbsent
          ? const Value.absent()
          : Value(personId),
      title: Value(title),
      description: description == null && nullToAbsent
          ? const Value.absent()
          : Value(description),
      coverPhoto: coverPhoto == null && nullToAbsent
          ? const Value.absent()
          : Value(coverPhoto),
      photos: Value(photos),
      createdAt: createdAt == null && nullToAbsent
          ? const Value.absent()
          : Value(createdAt),
      updatedAt: updatedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(updatedAt),
      lastSyncedAt: lastSyncedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(lastSyncedAt),
    );
  }

  factory GalleryData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return GalleryData(
      id: serializer.fromJson<int>(json['id']),
      personId: serializer.fromJson<int?>(json['personId']),
      title: serializer.fromJson<String>(json['title']),
      description: serializer.fromJson<String?>(json['description']),
      coverPhoto: serializer.fromJson<String?>(json['coverPhoto']),
      photos: serializer.fromJson<List<String>>(json['photos']),
      createdAt: serializer.fromJson<DateTime?>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime?>(json['updatedAt']),
      lastSyncedAt: serializer.fromJson<DateTime?>(json['lastSyncedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'personId': serializer.toJson<int?>(personId),
      'title': serializer.toJson<String>(title),
      'description': serializer.toJson<String?>(description),
      'coverPhoto': serializer.toJson<String?>(coverPhoto),
      'photos': serializer.toJson<List<String>>(photos),
      'createdAt': serializer.toJson<DateTime?>(createdAt),
      'updatedAt': serializer.toJson<DateTime?>(updatedAt),
      'lastSyncedAt': serializer.toJson<DateTime?>(lastSyncedAt),
    };
  }

  GalleryData copyWith({
    int? id,
    Value<int?> personId = const Value.absent(),
    String? title,
    Value<String?> description = const Value.absent(),
    Value<String?> coverPhoto = const Value.absent(),
    List<String>? photos,
    Value<DateTime?> createdAt = const Value.absent(),
    Value<DateTime?> updatedAt = const Value.absent(),
    Value<DateTime?> lastSyncedAt = const Value.absent(),
  }) => GalleryData(
    id: id ?? this.id,
    personId: personId.present ? personId.value : this.personId,
    title: title ?? this.title,
    description: description.present ? description.value : this.description,
    coverPhoto: coverPhoto.present ? coverPhoto.value : this.coverPhoto,
    photos: photos ?? this.photos,
    createdAt: createdAt.present ? createdAt.value : this.createdAt,
    updatedAt: updatedAt.present ? updatedAt.value : this.updatedAt,
    lastSyncedAt: lastSyncedAt.present ? lastSyncedAt.value : this.lastSyncedAt,
  );
  GalleryData copyWithCompanion(GalleriesCompanion data) {
    return GalleryData(
      id: data.id.present ? data.id.value : this.id,
      personId: data.personId.present ? data.personId.value : this.personId,
      title: data.title.present ? data.title.value : this.title,
      description: data.description.present
          ? data.description.value
          : this.description,
      coverPhoto: data.coverPhoto.present
          ? data.coverPhoto.value
          : this.coverPhoto,
      photos: data.photos.present ? data.photos.value : this.photos,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      lastSyncedAt: data.lastSyncedAt.present
          ? data.lastSyncedAt.value
          : this.lastSyncedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('GalleryData(')
          ..write('id: $id, ')
          ..write('personId: $personId, ')
          ..write('title: $title, ')
          ..write('description: $description, ')
          ..write('coverPhoto: $coverPhoto, ')
          ..write('photos: $photos, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('lastSyncedAt: $lastSyncedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    personId,
    title,
    description,
    coverPhoto,
    photos,
    createdAt,
    updatedAt,
    lastSyncedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is GalleryData &&
          other.id == this.id &&
          other.personId == this.personId &&
          other.title == this.title &&
          other.description == this.description &&
          other.coverPhoto == this.coverPhoto &&
          other.photos == this.photos &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.lastSyncedAt == this.lastSyncedAt);
}

class GalleriesCompanion extends UpdateCompanion<GalleryData> {
  final Value<int> id;
  final Value<int?> personId;
  final Value<String> title;
  final Value<String?> description;
  final Value<String?> coverPhoto;
  final Value<List<String>> photos;
  final Value<DateTime?> createdAt;
  final Value<DateTime?> updatedAt;
  final Value<DateTime?> lastSyncedAt;
  const GalleriesCompanion({
    this.id = const Value.absent(),
    this.personId = const Value.absent(),
    this.title = const Value.absent(),
    this.description = const Value.absent(),
    this.coverPhoto = const Value.absent(),
    this.photos = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.lastSyncedAt = const Value.absent(),
  });
  GalleriesCompanion.insert({
    this.id = const Value.absent(),
    this.personId = const Value.absent(),
    required String title,
    this.description = const Value.absent(),
    this.coverPhoto = const Value.absent(),
    required List<String> photos,
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.lastSyncedAt = const Value.absent(),
  }) : title = Value(title),
       photos = Value(photos);
  static Insertable<GalleryData> custom({
    Expression<int>? id,
    Expression<int>? personId,
    Expression<String>? title,
    Expression<String>? description,
    Expression<String>? coverPhoto,
    Expression<String>? photos,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<DateTime>? lastSyncedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (personId != null) 'person_id': personId,
      if (title != null) 'title': title,
      if (description != null) 'description': description,
      if (coverPhoto != null) 'cover_photo': coverPhoto,
      if (photos != null) 'photos': photos,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (lastSyncedAt != null) 'last_synced_at': lastSyncedAt,
    });
  }

  GalleriesCompanion copyWith({
    Value<int>? id,
    Value<int?>? personId,
    Value<String>? title,
    Value<String?>? description,
    Value<String?>? coverPhoto,
    Value<List<String>>? photos,
    Value<DateTime?>? createdAt,
    Value<DateTime?>? updatedAt,
    Value<DateTime?>? lastSyncedAt,
  }) {
    return GalleriesCompanion(
      id: id ?? this.id,
      personId: personId ?? this.personId,
      title: title ?? this.title,
      description: description ?? this.description,
      coverPhoto: coverPhoto ?? this.coverPhoto,
      photos: photos ?? this.photos,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      lastSyncedAt: lastSyncedAt ?? this.lastSyncedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (personId.present) {
      map['person_id'] = Variable<int>(personId.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (description.present) {
      map['description'] = Variable<String>(description.value);
    }
    if (coverPhoto.present) {
      map['cover_photo'] = Variable<String>(coverPhoto.value);
    }
    if (photos.present) {
      map['photos'] = Variable<String>(
        $GalleriesTable.$converterphotos.toSql(photos.value),
      );
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (lastSyncedAt.present) {
      map['last_synced_at'] = Variable<DateTime>(lastSyncedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('GalleriesCompanion(')
          ..write('id: $id, ')
          ..write('personId: $personId, ')
          ..write('title: $title, ')
          ..write('description: $description, ')
          ..write('coverPhoto: $coverPhoto, ')
          ..write('photos: $photos, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('lastSyncedAt: $lastSyncedAt')
          ..write(')'))
        .toString();
  }
}

class $DocumentariesTable extends Documentaries
    with TableInfo<$DocumentariesTable, DocumentaryData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $DocumentariesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _personIdMeta = const VerificationMeta(
    'personId',
  );
  @override
  late final GeneratedColumn<int> personId = GeneratedColumn<int>(
    'person_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
    'title',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _contentMeta = const VerificationMeta(
    'content',
  );
  @override
  late final GeneratedColumn<String> content = GeneratedColumn<String>(
    'content',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  late final GeneratedColumnWithTypeConverter<List<String>, String> photos =
      GeneratedColumn<String>(
        'photos',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<List<String>>($DocumentariesTable.$converterphotos);
  static const VerificationMeta _videoUrlMeta = const VerificationMeta(
    'videoUrl',
  );
  @override
  late final GeneratedColumn<String> videoUrl = GeneratedColumn<String>(
    'video_url',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _documentMeta = const VerificationMeta(
    'document',
  );
  @override
  late final GeneratedColumn<String> document = GeneratedColumn<String>(
    'document',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _publishedDateMeta = const VerificationMeta(
    'publishedDate',
  );
  @override
  late final GeneratedColumn<String> publishedDate = GeneratedColumn<String>(
    'published_date',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
    'status',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _lastSyncedAtMeta = const VerificationMeta(
    'lastSyncedAt',
  );
  @override
  late final GeneratedColumn<DateTime> lastSyncedAt = GeneratedColumn<DateTime>(
    'last_synced_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    personId,
    title,
    content,
    photos,
    videoUrl,
    document,
    publishedDate,
    status,
    createdAt,
    updatedAt,
    lastSyncedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'documentaries';
  @override
  VerificationContext validateIntegrity(
    Insertable<DocumentaryData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('person_id')) {
      context.handle(
        _personIdMeta,
        personId.isAcceptableOrUnknown(data['person_id']!, _personIdMeta),
      );
    }
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('content')) {
      context.handle(
        _contentMeta,
        content.isAcceptableOrUnknown(data['content']!, _contentMeta),
      );
    }
    if (data.containsKey('video_url')) {
      context.handle(
        _videoUrlMeta,
        videoUrl.isAcceptableOrUnknown(data['video_url']!, _videoUrlMeta),
      );
    }
    if (data.containsKey('document')) {
      context.handle(
        _documentMeta,
        document.isAcceptableOrUnknown(data['document']!, _documentMeta),
      );
    }
    if (data.containsKey('published_date')) {
      context.handle(
        _publishedDateMeta,
        publishedDate.isAcceptableOrUnknown(
          data['published_date']!,
          _publishedDateMeta,
        ),
      );
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    if (data.containsKey('last_synced_at')) {
      context.handle(
        _lastSyncedAtMeta,
        lastSyncedAt.isAcceptableOrUnknown(
          data['last_synced_at']!,
          _lastSyncedAtMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  DocumentaryData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return DocumentaryData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      personId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}person_id'],
      ),
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      )!,
      content: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}content'],
      ),
      photos: $DocumentariesTable.$converterphotos.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}photos'],
        )!,
      ),
      videoUrl: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}video_url'],
      ),
      document: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}document'],
      ),
      publishedDate: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}published_date'],
      ),
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      ),
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      ),
      lastSyncedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}last_synced_at'],
      ),
    );
  }

  @override
  $DocumentariesTable createAlias(String alias) {
    return $DocumentariesTable(attachedDatabase, alias);
  }

  static TypeConverter<List<String>, String> $converterphotos =
      const StringListConverter();
}

class DocumentaryData extends DataClass implements Insertable<DocumentaryData> {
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
  final DateTime? lastSyncedAt;
  const DocumentaryData({
    required this.id,
    this.personId,
    required this.title,
    this.content,
    required this.photos,
    this.videoUrl,
    this.document,
    this.publishedDate,
    this.status,
    this.createdAt,
    this.updatedAt,
    this.lastSyncedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    if (!nullToAbsent || personId != null) {
      map['person_id'] = Variable<int>(personId);
    }
    map['title'] = Variable<String>(title);
    if (!nullToAbsent || content != null) {
      map['content'] = Variable<String>(content);
    }
    {
      map['photos'] = Variable<String>(
        $DocumentariesTable.$converterphotos.toSql(photos),
      );
    }
    if (!nullToAbsent || videoUrl != null) {
      map['video_url'] = Variable<String>(videoUrl);
    }
    if (!nullToAbsent || document != null) {
      map['document'] = Variable<String>(document);
    }
    if (!nullToAbsent || publishedDate != null) {
      map['published_date'] = Variable<String>(publishedDate);
    }
    if (!nullToAbsent || status != null) {
      map['status'] = Variable<String>(status);
    }
    if (!nullToAbsent || createdAt != null) {
      map['created_at'] = Variable<DateTime>(createdAt);
    }
    if (!nullToAbsent || updatedAt != null) {
      map['updated_at'] = Variable<DateTime>(updatedAt);
    }
    if (!nullToAbsent || lastSyncedAt != null) {
      map['last_synced_at'] = Variable<DateTime>(lastSyncedAt);
    }
    return map;
  }

  DocumentariesCompanion toCompanion(bool nullToAbsent) {
    return DocumentariesCompanion(
      id: Value(id),
      personId: personId == null && nullToAbsent
          ? const Value.absent()
          : Value(personId),
      title: Value(title),
      content: content == null && nullToAbsent
          ? const Value.absent()
          : Value(content),
      photos: Value(photos),
      videoUrl: videoUrl == null && nullToAbsent
          ? const Value.absent()
          : Value(videoUrl),
      document: document == null && nullToAbsent
          ? const Value.absent()
          : Value(document),
      publishedDate: publishedDate == null && nullToAbsent
          ? const Value.absent()
          : Value(publishedDate),
      status: status == null && nullToAbsent
          ? const Value.absent()
          : Value(status),
      createdAt: createdAt == null && nullToAbsent
          ? const Value.absent()
          : Value(createdAt),
      updatedAt: updatedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(updatedAt),
      lastSyncedAt: lastSyncedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(lastSyncedAt),
    );
  }

  factory DocumentaryData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return DocumentaryData(
      id: serializer.fromJson<int>(json['id']),
      personId: serializer.fromJson<int?>(json['personId']),
      title: serializer.fromJson<String>(json['title']),
      content: serializer.fromJson<String?>(json['content']),
      photos: serializer.fromJson<List<String>>(json['photos']),
      videoUrl: serializer.fromJson<String?>(json['videoUrl']),
      document: serializer.fromJson<String?>(json['document']),
      publishedDate: serializer.fromJson<String?>(json['publishedDate']),
      status: serializer.fromJson<String?>(json['status']),
      createdAt: serializer.fromJson<DateTime?>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime?>(json['updatedAt']),
      lastSyncedAt: serializer.fromJson<DateTime?>(json['lastSyncedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'personId': serializer.toJson<int?>(personId),
      'title': serializer.toJson<String>(title),
      'content': serializer.toJson<String?>(content),
      'photos': serializer.toJson<List<String>>(photos),
      'videoUrl': serializer.toJson<String?>(videoUrl),
      'document': serializer.toJson<String?>(document),
      'publishedDate': serializer.toJson<String?>(publishedDate),
      'status': serializer.toJson<String?>(status),
      'createdAt': serializer.toJson<DateTime?>(createdAt),
      'updatedAt': serializer.toJson<DateTime?>(updatedAt),
      'lastSyncedAt': serializer.toJson<DateTime?>(lastSyncedAt),
    };
  }

  DocumentaryData copyWith({
    int? id,
    Value<int?> personId = const Value.absent(),
    String? title,
    Value<String?> content = const Value.absent(),
    List<String>? photos,
    Value<String?> videoUrl = const Value.absent(),
    Value<String?> document = const Value.absent(),
    Value<String?> publishedDate = const Value.absent(),
    Value<String?> status = const Value.absent(),
    Value<DateTime?> createdAt = const Value.absent(),
    Value<DateTime?> updatedAt = const Value.absent(),
    Value<DateTime?> lastSyncedAt = const Value.absent(),
  }) => DocumentaryData(
    id: id ?? this.id,
    personId: personId.present ? personId.value : this.personId,
    title: title ?? this.title,
    content: content.present ? content.value : this.content,
    photos: photos ?? this.photos,
    videoUrl: videoUrl.present ? videoUrl.value : this.videoUrl,
    document: document.present ? document.value : this.document,
    publishedDate: publishedDate.present
        ? publishedDate.value
        : this.publishedDate,
    status: status.present ? status.value : this.status,
    createdAt: createdAt.present ? createdAt.value : this.createdAt,
    updatedAt: updatedAt.present ? updatedAt.value : this.updatedAt,
    lastSyncedAt: lastSyncedAt.present ? lastSyncedAt.value : this.lastSyncedAt,
  );
  DocumentaryData copyWithCompanion(DocumentariesCompanion data) {
    return DocumentaryData(
      id: data.id.present ? data.id.value : this.id,
      personId: data.personId.present ? data.personId.value : this.personId,
      title: data.title.present ? data.title.value : this.title,
      content: data.content.present ? data.content.value : this.content,
      photos: data.photos.present ? data.photos.value : this.photos,
      videoUrl: data.videoUrl.present ? data.videoUrl.value : this.videoUrl,
      document: data.document.present ? data.document.value : this.document,
      publishedDate: data.publishedDate.present
          ? data.publishedDate.value
          : this.publishedDate,
      status: data.status.present ? data.status.value : this.status,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      lastSyncedAt: data.lastSyncedAt.present
          ? data.lastSyncedAt.value
          : this.lastSyncedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('DocumentaryData(')
          ..write('id: $id, ')
          ..write('personId: $personId, ')
          ..write('title: $title, ')
          ..write('content: $content, ')
          ..write('photos: $photos, ')
          ..write('videoUrl: $videoUrl, ')
          ..write('document: $document, ')
          ..write('publishedDate: $publishedDate, ')
          ..write('status: $status, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('lastSyncedAt: $lastSyncedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    personId,
    title,
    content,
    photos,
    videoUrl,
    document,
    publishedDate,
    status,
    createdAt,
    updatedAt,
    lastSyncedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is DocumentaryData &&
          other.id == this.id &&
          other.personId == this.personId &&
          other.title == this.title &&
          other.content == this.content &&
          other.photos == this.photos &&
          other.videoUrl == this.videoUrl &&
          other.document == this.document &&
          other.publishedDate == this.publishedDate &&
          other.status == this.status &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.lastSyncedAt == this.lastSyncedAt);
}

class DocumentariesCompanion extends UpdateCompanion<DocumentaryData> {
  final Value<int> id;
  final Value<int?> personId;
  final Value<String> title;
  final Value<String?> content;
  final Value<List<String>> photos;
  final Value<String?> videoUrl;
  final Value<String?> document;
  final Value<String?> publishedDate;
  final Value<String?> status;
  final Value<DateTime?> createdAt;
  final Value<DateTime?> updatedAt;
  final Value<DateTime?> lastSyncedAt;
  const DocumentariesCompanion({
    this.id = const Value.absent(),
    this.personId = const Value.absent(),
    this.title = const Value.absent(),
    this.content = const Value.absent(),
    this.photos = const Value.absent(),
    this.videoUrl = const Value.absent(),
    this.document = const Value.absent(),
    this.publishedDate = const Value.absent(),
    this.status = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.lastSyncedAt = const Value.absent(),
  });
  DocumentariesCompanion.insert({
    this.id = const Value.absent(),
    this.personId = const Value.absent(),
    required String title,
    this.content = const Value.absent(),
    required List<String> photos,
    this.videoUrl = const Value.absent(),
    this.document = const Value.absent(),
    this.publishedDate = const Value.absent(),
    this.status = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.lastSyncedAt = const Value.absent(),
  }) : title = Value(title),
       photos = Value(photos);
  static Insertable<DocumentaryData> custom({
    Expression<int>? id,
    Expression<int>? personId,
    Expression<String>? title,
    Expression<String>? content,
    Expression<String>? photos,
    Expression<String>? videoUrl,
    Expression<String>? document,
    Expression<String>? publishedDate,
    Expression<String>? status,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<DateTime>? lastSyncedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (personId != null) 'person_id': personId,
      if (title != null) 'title': title,
      if (content != null) 'content': content,
      if (photos != null) 'photos': photos,
      if (videoUrl != null) 'video_url': videoUrl,
      if (document != null) 'document': document,
      if (publishedDate != null) 'published_date': publishedDate,
      if (status != null) 'status': status,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (lastSyncedAt != null) 'last_synced_at': lastSyncedAt,
    });
  }

  DocumentariesCompanion copyWith({
    Value<int>? id,
    Value<int?>? personId,
    Value<String>? title,
    Value<String?>? content,
    Value<List<String>>? photos,
    Value<String?>? videoUrl,
    Value<String?>? document,
    Value<String?>? publishedDate,
    Value<String?>? status,
    Value<DateTime?>? createdAt,
    Value<DateTime?>? updatedAt,
    Value<DateTime?>? lastSyncedAt,
  }) {
    return DocumentariesCompanion(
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
      lastSyncedAt: lastSyncedAt ?? this.lastSyncedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (personId.present) {
      map['person_id'] = Variable<int>(personId.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (content.present) {
      map['content'] = Variable<String>(content.value);
    }
    if (photos.present) {
      map['photos'] = Variable<String>(
        $DocumentariesTable.$converterphotos.toSql(photos.value),
      );
    }
    if (videoUrl.present) {
      map['video_url'] = Variable<String>(videoUrl.value);
    }
    if (document.present) {
      map['document'] = Variable<String>(document.value);
    }
    if (publishedDate.present) {
      map['published_date'] = Variable<String>(publishedDate.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (lastSyncedAt.present) {
      map['last_synced_at'] = Variable<DateTime>(lastSyncedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('DocumentariesCompanion(')
          ..write('id: $id, ')
          ..write('personId: $personId, ')
          ..write('title: $title, ')
          ..write('content: $content, ')
          ..write('photos: $photos, ')
          ..write('videoUrl: $videoUrl, ')
          ..write('document: $document, ')
          ..write('publishedDate: $publishedDate, ')
          ..write('status: $status, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('lastSyncedAt: $lastSyncedAt')
          ..write(')'))
        .toString();
  }
}

class $PersonsTable extends Persons with TableInfo<$PersonsTable, PersonData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PersonsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
    'title',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _firstNameMeta = const VerificationMeta(
    'firstName',
  );
  @override
  late final GeneratedColumn<String> firstName = GeneratedColumn<String>(
    'first_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _middleNameMeta = const VerificationMeta(
    'middleName',
  );
  @override
  late final GeneratedColumn<String> middleName = GeneratedColumn<String>(
    'middle_name',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _lastNameMeta = const VerificationMeta(
    'lastName',
  );
  @override
  late final GeneratedColumn<String> lastName = GeneratedColumn<String>(
    'last_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _genderMeta = const VerificationMeta('gender');
  @override
  late final GeneratedColumn<String> gender = GeneratedColumn<String>(
    'gender',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _dateOfBirthMeta = const VerificationMeta(
    'dateOfBirth',
  );
  @override
  late final GeneratedColumn<String> dateOfBirth = GeneratedColumn<String>(
    'date_of_birth',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _dateOfDeathMeta = const VerificationMeta(
    'dateOfDeath',
  );
  @override
  late final GeneratedColumn<String> dateOfDeath = GeneratedColumn<String>(
    'date_of_death',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _placeOfBirthMeta = const VerificationMeta(
    'placeOfBirth',
  );
  @override
  late final GeneratedColumn<String> placeOfBirth = GeneratedColumn<String>(
    'place_of_birth',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _nationalityMeta = const VerificationMeta(
    'nationality',
  );
  @override
  late final GeneratedColumn<String> nationality = GeneratedColumn<String>(
    'nationality',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _stateMeta = const VerificationMeta('state');
  @override
  late final GeneratedColumn<String> state = GeneratedColumn<String>(
    'state',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _lgaMeta = const VerificationMeta('lga');
  @override
  late final GeneratedColumn<String> lga = GeneratedColumn<String>(
    'lga',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _villageMeta = const VerificationMeta(
    'village',
  );
  @override
  late final GeneratedColumn<String> village = GeneratedColumn<String>(
    'village',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _homeAddressMeta = const VerificationMeta(
    'homeAddress',
  );
  @override
  late final GeneratedColumn<String> homeAddress = GeneratedColumn<String>(
    'home_address',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _currentAddressMeta = const VerificationMeta(
    'currentAddress',
  );
  @override
  late final GeneratedColumn<String> currentAddress = GeneratedColumn<String>(
    'current_address',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _occupationMeta = const VerificationMeta(
    'occupation',
  );
  @override
  late final GeneratedColumn<String> occupation = GeneratedColumn<String>(
    'occupation',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _companyMeta = const VerificationMeta(
    'company',
  );
  @override
  late final GeneratedColumn<String> company = GeneratedColumn<String>(
    'company',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _phoneMeta = const VerificationMeta('phone');
  @override
  late final GeneratedColumn<String> phone = GeneratedColumn<String>(
    'phone',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _emailMeta = const VerificationMeta('email');
  @override
  late final GeneratedColumn<String> email = GeneratedColumn<String>(
    'email',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _religionMeta = const VerificationMeta(
    'religion',
  );
  @override
  late final GeneratedColumn<String> religion = GeneratedColumn<String>(
    'religion',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _tribeMeta = const VerificationMeta('tribe');
  @override
  late final GeneratedColumn<String> tribe = GeneratedColumn<String>(
    'tribe',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _maritalStatusMeta = const VerificationMeta(
    'maritalStatus',
  );
  @override
  late final GeneratedColumn<String> maritalStatus = GeneratedColumn<String>(
    'marital_status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _bloodGroupMeta = const VerificationMeta(
    'bloodGroup',
  );
  @override
  late final GeneratedColumn<String> bloodGroup = GeneratedColumn<String>(
    'blood_group',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _genotypeMeta = const VerificationMeta(
    'genotype',
  );
  @override
  late final GeneratedColumn<String> genotype = GeneratedColumn<String>(
    'genotype',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _biographyMeta = const VerificationMeta(
    'biography',
  );
  @override
  late final GeneratedColumn<String> biography = GeneratedColumn<String>(
    'biography',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _passportMeta = const VerificationMeta(
    'passport',
  );
  @override
  late final GeneratedColumn<String> passport = GeneratedColumn<String>(
    'passport',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _fatherIdMeta = const VerificationMeta(
    'fatherId',
  );
  @override
  late final GeneratedColumn<int> fatherId = GeneratedColumn<int>(
    'father_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _motherIdMeta = const VerificationMeta(
    'motherId',
  );
  @override
  late final GeneratedColumn<int> motherId = GeneratedColumn<int>(
    'mother_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _createdByMeta = const VerificationMeta(
    'createdBy',
  );
  @override
  late final GeneratedColumn<int> createdBy = GeneratedColumn<int>(
    'created_by',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
    'status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _lastSyncedAtMeta = const VerificationMeta(
    'lastSyncedAt',
  );
  @override
  late final GeneratedColumn<DateTime> lastSyncedAt = GeneratedColumn<DateTime>(
    'last_synced_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    title,
    firstName,
    middleName,
    lastName,
    gender,
    dateOfBirth,
    dateOfDeath,
    placeOfBirth,
    nationality,
    state,
    lga,
    village,
    homeAddress,
    currentAddress,
    occupation,
    company,
    phone,
    email,
    religion,
    tribe,
    maritalStatus,
    bloodGroup,
    genotype,
    biography,
    passport,
    fatherId,
    motherId,
    createdBy,
    status,
    createdAt,
    updatedAt,
    lastSyncedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'persons';
  @override
  VerificationContext validateIntegrity(
    Insertable<PersonData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    }
    if (data.containsKey('first_name')) {
      context.handle(
        _firstNameMeta,
        firstName.isAcceptableOrUnknown(data['first_name']!, _firstNameMeta),
      );
    } else if (isInserting) {
      context.missing(_firstNameMeta);
    }
    if (data.containsKey('middle_name')) {
      context.handle(
        _middleNameMeta,
        middleName.isAcceptableOrUnknown(data['middle_name']!, _middleNameMeta),
      );
    }
    if (data.containsKey('last_name')) {
      context.handle(
        _lastNameMeta,
        lastName.isAcceptableOrUnknown(data['last_name']!, _lastNameMeta),
      );
    } else if (isInserting) {
      context.missing(_lastNameMeta);
    }
    if (data.containsKey('gender')) {
      context.handle(
        _genderMeta,
        gender.isAcceptableOrUnknown(data['gender']!, _genderMeta),
      );
    } else if (isInserting) {
      context.missing(_genderMeta);
    }
    if (data.containsKey('date_of_birth')) {
      context.handle(
        _dateOfBirthMeta,
        dateOfBirth.isAcceptableOrUnknown(
          data['date_of_birth']!,
          _dateOfBirthMeta,
        ),
      );
    }
    if (data.containsKey('date_of_death')) {
      context.handle(
        _dateOfDeathMeta,
        dateOfDeath.isAcceptableOrUnknown(
          data['date_of_death']!,
          _dateOfDeathMeta,
        ),
      );
    }
    if (data.containsKey('place_of_birth')) {
      context.handle(
        _placeOfBirthMeta,
        placeOfBirth.isAcceptableOrUnknown(
          data['place_of_birth']!,
          _placeOfBirthMeta,
        ),
      );
    }
    if (data.containsKey('nationality')) {
      context.handle(
        _nationalityMeta,
        nationality.isAcceptableOrUnknown(
          data['nationality']!,
          _nationalityMeta,
        ),
      );
    }
    if (data.containsKey('state')) {
      context.handle(
        _stateMeta,
        state.isAcceptableOrUnknown(data['state']!, _stateMeta),
      );
    }
    if (data.containsKey('lga')) {
      context.handle(
        _lgaMeta,
        lga.isAcceptableOrUnknown(data['lga']!, _lgaMeta),
      );
    }
    if (data.containsKey('village')) {
      context.handle(
        _villageMeta,
        village.isAcceptableOrUnknown(data['village']!, _villageMeta),
      );
    }
    if (data.containsKey('home_address')) {
      context.handle(
        _homeAddressMeta,
        homeAddress.isAcceptableOrUnknown(
          data['home_address']!,
          _homeAddressMeta,
        ),
      );
    }
    if (data.containsKey('current_address')) {
      context.handle(
        _currentAddressMeta,
        currentAddress.isAcceptableOrUnknown(
          data['current_address']!,
          _currentAddressMeta,
        ),
      );
    }
    if (data.containsKey('occupation')) {
      context.handle(
        _occupationMeta,
        occupation.isAcceptableOrUnknown(data['occupation']!, _occupationMeta),
      );
    }
    if (data.containsKey('company')) {
      context.handle(
        _companyMeta,
        company.isAcceptableOrUnknown(data['company']!, _companyMeta),
      );
    }
    if (data.containsKey('phone')) {
      context.handle(
        _phoneMeta,
        phone.isAcceptableOrUnknown(data['phone']!, _phoneMeta),
      );
    }
    if (data.containsKey('email')) {
      context.handle(
        _emailMeta,
        email.isAcceptableOrUnknown(data['email']!, _emailMeta),
      );
    }
    if (data.containsKey('religion')) {
      context.handle(
        _religionMeta,
        religion.isAcceptableOrUnknown(data['religion']!, _religionMeta),
      );
    }
    if (data.containsKey('tribe')) {
      context.handle(
        _tribeMeta,
        tribe.isAcceptableOrUnknown(data['tribe']!, _tribeMeta),
      );
    }
    if (data.containsKey('marital_status')) {
      context.handle(
        _maritalStatusMeta,
        maritalStatus.isAcceptableOrUnknown(
          data['marital_status']!,
          _maritalStatusMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_maritalStatusMeta);
    }
    if (data.containsKey('blood_group')) {
      context.handle(
        _bloodGroupMeta,
        bloodGroup.isAcceptableOrUnknown(data['blood_group']!, _bloodGroupMeta),
      );
    }
    if (data.containsKey('genotype')) {
      context.handle(
        _genotypeMeta,
        genotype.isAcceptableOrUnknown(data['genotype']!, _genotypeMeta),
      );
    }
    if (data.containsKey('biography')) {
      context.handle(
        _biographyMeta,
        biography.isAcceptableOrUnknown(data['biography']!, _biographyMeta),
      );
    }
    if (data.containsKey('passport')) {
      context.handle(
        _passportMeta,
        passport.isAcceptableOrUnknown(data['passport']!, _passportMeta),
      );
    }
    if (data.containsKey('father_id')) {
      context.handle(
        _fatherIdMeta,
        fatherId.isAcceptableOrUnknown(data['father_id']!, _fatherIdMeta),
      );
    }
    if (data.containsKey('mother_id')) {
      context.handle(
        _motherIdMeta,
        motherId.isAcceptableOrUnknown(data['mother_id']!, _motherIdMeta),
      );
    }
    if (data.containsKey('created_by')) {
      context.handle(
        _createdByMeta,
        createdBy.isAcceptableOrUnknown(data['created_by']!, _createdByMeta),
      );
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    } else if (isInserting) {
      context.missing(_statusMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    if (data.containsKey('last_synced_at')) {
      context.handle(
        _lastSyncedAtMeta,
        lastSyncedAt.isAcceptableOrUnknown(
          data['last_synced_at']!,
          _lastSyncedAtMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  PersonData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PersonData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      ),
      firstName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}first_name'],
      )!,
      middleName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}middle_name'],
      ),
      lastName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}last_name'],
      )!,
      gender: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}gender'],
      )!,
      dateOfBirth: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}date_of_birth'],
      ),
      dateOfDeath: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}date_of_death'],
      ),
      placeOfBirth: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}place_of_birth'],
      ),
      nationality: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}nationality'],
      ),
      state: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}state'],
      ),
      lga: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}lga'],
      ),
      village: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}village'],
      ),
      homeAddress: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}home_address'],
      ),
      currentAddress: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}current_address'],
      ),
      occupation: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}occupation'],
      ),
      company: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}company'],
      ),
      phone: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}phone'],
      ),
      email: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}email'],
      ),
      religion: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}religion'],
      ),
      tribe: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}tribe'],
      ),
      maritalStatus: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}marital_status'],
      )!,
      bloodGroup: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}blood_group'],
      ),
      genotype: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}genotype'],
      ),
      biography: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}biography'],
      ),
      passport: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}passport'],
      ),
      fatherId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}father_id'],
      ),
      motherId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}mother_id'],
      ),
      createdBy: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}created_by'],
      ),
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      ),
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      ),
      lastSyncedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}last_synced_at'],
      ),
    );
  }

  @override
  $PersonsTable createAlias(String alias) {
    return $PersonsTable(attachedDatabase, alias);
  }
}

class PersonData extends DataClass implements Insertable<PersonData> {
  final int id;
  final String? title;
  final String firstName;
  final String? middleName;
  final String lastName;
  final String gender;
  final String? dateOfBirth;
  final String? dateOfDeath;
  final String? placeOfBirth;
  final String? nationality;
  final String? state;
  final String? lga;
  final String? village;
  final String? homeAddress;
  final String? currentAddress;
  final String? occupation;
  final String? company;
  final String? phone;
  final String? email;
  final String? religion;
  final String? tribe;
  final String maritalStatus;
  final String? bloodGroup;
  final String? genotype;
  final String? biography;
  final String? passport;
  final int? fatherId;
  final int? motherId;
  final int? createdBy;
  final String status;
  final DateTime? createdAt;
  final DateTime? updatedAt;
  final DateTime? lastSyncedAt;
  const PersonData({
    required this.id,
    this.title,
    required this.firstName,
    this.middleName,
    required this.lastName,
    required this.gender,
    this.dateOfBirth,
    this.dateOfDeath,
    this.placeOfBirth,
    this.nationality,
    this.state,
    this.lga,
    this.village,
    this.homeAddress,
    this.currentAddress,
    this.occupation,
    this.company,
    this.phone,
    this.email,
    this.religion,
    this.tribe,
    required this.maritalStatus,
    this.bloodGroup,
    this.genotype,
    this.biography,
    this.passport,
    this.fatherId,
    this.motherId,
    this.createdBy,
    required this.status,
    this.createdAt,
    this.updatedAt,
    this.lastSyncedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    if (!nullToAbsent || title != null) {
      map['title'] = Variable<String>(title);
    }
    map['first_name'] = Variable<String>(firstName);
    if (!nullToAbsent || middleName != null) {
      map['middle_name'] = Variable<String>(middleName);
    }
    map['last_name'] = Variable<String>(lastName);
    map['gender'] = Variable<String>(gender);
    if (!nullToAbsent || dateOfBirth != null) {
      map['date_of_birth'] = Variable<String>(dateOfBirth);
    }
    if (!nullToAbsent || dateOfDeath != null) {
      map['date_of_death'] = Variable<String>(dateOfDeath);
    }
    if (!nullToAbsent || placeOfBirth != null) {
      map['place_of_birth'] = Variable<String>(placeOfBirth);
    }
    if (!nullToAbsent || nationality != null) {
      map['nationality'] = Variable<String>(nationality);
    }
    if (!nullToAbsent || state != null) {
      map['state'] = Variable<String>(state);
    }
    if (!nullToAbsent || lga != null) {
      map['lga'] = Variable<String>(lga);
    }
    if (!nullToAbsent || village != null) {
      map['village'] = Variable<String>(village);
    }
    if (!nullToAbsent || homeAddress != null) {
      map['home_address'] = Variable<String>(homeAddress);
    }
    if (!nullToAbsent || currentAddress != null) {
      map['current_address'] = Variable<String>(currentAddress);
    }
    if (!nullToAbsent || occupation != null) {
      map['occupation'] = Variable<String>(occupation);
    }
    if (!nullToAbsent || company != null) {
      map['company'] = Variable<String>(company);
    }
    if (!nullToAbsent || phone != null) {
      map['phone'] = Variable<String>(phone);
    }
    if (!nullToAbsent || email != null) {
      map['email'] = Variable<String>(email);
    }
    if (!nullToAbsent || religion != null) {
      map['religion'] = Variable<String>(religion);
    }
    if (!nullToAbsent || tribe != null) {
      map['tribe'] = Variable<String>(tribe);
    }
    map['marital_status'] = Variable<String>(maritalStatus);
    if (!nullToAbsent || bloodGroup != null) {
      map['blood_group'] = Variable<String>(bloodGroup);
    }
    if (!nullToAbsent || genotype != null) {
      map['genotype'] = Variable<String>(genotype);
    }
    if (!nullToAbsent || biography != null) {
      map['biography'] = Variable<String>(biography);
    }
    if (!nullToAbsent || passport != null) {
      map['passport'] = Variable<String>(passport);
    }
    if (!nullToAbsent || fatherId != null) {
      map['father_id'] = Variable<int>(fatherId);
    }
    if (!nullToAbsent || motherId != null) {
      map['mother_id'] = Variable<int>(motherId);
    }
    if (!nullToAbsent || createdBy != null) {
      map['created_by'] = Variable<int>(createdBy);
    }
    map['status'] = Variable<String>(status);
    if (!nullToAbsent || createdAt != null) {
      map['created_at'] = Variable<DateTime>(createdAt);
    }
    if (!nullToAbsent || updatedAt != null) {
      map['updated_at'] = Variable<DateTime>(updatedAt);
    }
    if (!nullToAbsent || lastSyncedAt != null) {
      map['last_synced_at'] = Variable<DateTime>(lastSyncedAt);
    }
    return map;
  }

  PersonsCompanion toCompanion(bool nullToAbsent) {
    return PersonsCompanion(
      id: Value(id),
      title: title == null && nullToAbsent
          ? const Value.absent()
          : Value(title),
      firstName: Value(firstName),
      middleName: middleName == null && nullToAbsent
          ? const Value.absent()
          : Value(middleName),
      lastName: Value(lastName),
      gender: Value(gender),
      dateOfBirth: dateOfBirth == null && nullToAbsent
          ? const Value.absent()
          : Value(dateOfBirth),
      dateOfDeath: dateOfDeath == null && nullToAbsent
          ? const Value.absent()
          : Value(dateOfDeath),
      placeOfBirth: placeOfBirth == null && nullToAbsent
          ? const Value.absent()
          : Value(placeOfBirth),
      nationality: nationality == null && nullToAbsent
          ? const Value.absent()
          : Value(nationality),
      state: state == null && nullToAbsent
          ? const Value.absent()
          : Value(state),
      lga: lga == null && nullToAbsent ? const Value.absent() : Value(lga),
      village: village == null && nullToAbsent
          ? const Value.absent()
          : Value(village),
      homeAddress: homeAddress == null && nullToAbsent
          ? const Value.absent()
          : Value(homeAddress),
      currentAddress: currentAddress == null && nullToAbsent
          ? const Value.absent()
          : Value(currentAddress),
      occupation: occupation == null && nullToAbsent
          ? const Value.absent()
          : Value(occupation),
      company: company == null && nullToAbsent
          ? const Value.absent()
          : Value(company),
      phone: phone == null && nullToAbsent
          ? const Value.absent()
          : Value(phone),
      email: email == null && nullToAbsent
          ? const Value.absent()
          : Value(email),
      religion: religion == null && nullToAbsent
          ? const Value.absent()
          : Value(religion),
      tribe: tribe == null && nullToAbsent
          ? const Value.absent()
          : Value(tribe),
      maritalStatus: Value(maritalStatus),
      bloodGroup: bloodGroup == null && nullToAbsent
          ? const Value.absent()
          : Value(bloodGroup),
      genotype: genotype == null && nullToAbsent
          ? const Value.absent()
          : Value(genotype),
      biography: biography == null && nullToAbsent
          ? const Value.absent()
          : Value(biography),
      passport: passport == null && nullToAbsent
          ? const Value.absent()
          : Value(passport),
      fatherId: fatherId == null && nullToAbsent
          ? const Value.absent()
          : Value(fatherId),
      motherId: motherId == null && nullToAbsent
          ? const Value.absent()
          : Value(motherId),
      createdBy: createdBy == null && nullToAbsent
          ? const Value.absent()
          : Value(createdBy),
      status: Value(status),
      createdAt: createdAt == null && nullToAbsent
          ? const Value.absent()
          : Value(createdAt),
      updatedAt: updatedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(updatedAt),
      lastSyncedAt: lastSyncedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(lastSyncedAt),
    );
  }

  factory PersonData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PersonData(
      id: serializer.fromJson<int>(json['id']),
      title: serializer.fromJson<String?>(json['title']),
      firstName: serializer.fromJson<String>(json['firstName']),
      middleName: serializer.fromJson<String?>(json['middleName']),
      lastName: serializer.fromJson<String>(json['lastName']),
      gender: serializer.fromJson<String>(json['gender']),
      dateOfBirth: serializer.fromJson<String?>(json['dateOfBirth']),
      dateOfDeath: serializer.fromJson<String?>(json['dateOfDeath']),
      placeOfBirth: serializer.fromJson<String?>(json['placeOfBirth']),
      nationality: serializer.fromJson<String?>(json['nationality']),
      state: serializer.fromJson<String?>(json['state']),
      lga: serializer.fromJson<String?>(json['lga']),
      village: serializer.fromJson<String?>(json['village']),
      homeAddress: serializer.fromJson<String?>(json['homeAddress']),
      currentAddress: serializer.fromJson<String?>(json['currentAddress']),
      occupation: serializer.fromJson<String?>(json['occupation']),
      company: serializer.fromJson<String?>(json['company']),
      phone: serializer.fromJson<String?>(json['phone']),
      email: serializer.fromJson<String?>(json['email']),
      religion: serializer.fromJson<String?>(json['religion']),
      tribe: serializer.fromJson<String?>(json['tribe']),
      maritalStatus: serializer.fromJson<String>(json['maritalStatus']),
      bloodGroup: serializer.fromJson<String?>(json['bloodGroup']),
      genotype: serializer.fromJson<String?>(json['genotype']),
      biography: serializer.fromJson<String?>(json['biography']),
      passport: serializer.fromJson<String?>(json['passport']),
      fatherId: serializer.fromJson<int?>(json['fatherId']),
      motherId: serializer.fromJson<int?>(json['motherId']),
      createdBy: serializer.fromJson<int?>(json['createdBy']),
      status: serializer.fromJson<String>(json['status']),
      createdAt: serializer.fromJson<DateTime?>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime?>(json['updatedAt']),
      lastSyncedAt: serializer.fromJson<DateTime?>(json['lastSyncedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'title': serializer.toJson<String?>(title),
      'firstName': serializer.toJson<String>(firstName),
      'middleName': serializer.toJson<String?>(middleName),
      'lastName': serializer.toJson<String>(lastName),
      'gender': serializer.toJson<String>(gender),
      'dateOfBirth': serializer.toJson<String?>(dateOfBirth),
      'dateOfDeath': serializer.toJson<String?>(dateOfDeath),
      'placeOfBirth': serializer.toJson<String?>(placeOfBirth),
      'nationality': serializer.toJson<String?>(nationality),
      'state': serializer.toJson<String?>(state),
      'lga': serializer.toJson<String?>(lga),
      'village': serializer.toJson<String?>(village),
      'homeAddress': serializer.toJson<String?>(homeAddress),
      'currentAddress': serializer.toJson<String?>(currentAddress),
      'occupation': serializer.toJson<String?>(occupation),
      'company': serializer.toJson<String?>(company),
      'phone': serializer.toJson<String?>(phone),
      'email': serializer.toJson<String?>(email),
      'religion': serializer.toJson<String?>(religion),
      'tribe': serializer.toJson<String?>(tribe),
      'maritalStatus': serializer.toJson<String>(maritalStatus),
      'bloodGroup': serializer.toJson<String?>(bloodGroup),
      'genotype': serializer.toJson<String?>(genotype),
      'biography': serializer.toJson<String?>(biography),
      'passport': serializer.toJson<String?>(passport),
      'fatherId': serializer.toJson<int?>(fatherId),
      'motherId': serializer.toJson<int?>(motherId),
      'createdBy': serializer.toJson<int?>(createdBy),
      'status': serializer.toJson<String>(status),
      'createdAt': serializer.toJson<DateTime?>(createdAt),
      'updatedAt': serializer.toJson<DateTime?>(updatedAt),
      'lastSyncedAt': serializer.toJson<DateTime?>(lastSyncedAt),
    };
  }

  PersonData copyWith({
    int? id,
    Value<String?> title = const Value.absent(),
    String? firstName,
    Value<String?> middleName = const Value.absent(),
    String? lastName,
    String? gender,
    Value<String?> dateOfBirth = const Value.absent(),
    Value<String?> dateOfDeath = const Value.absent(),
    Value<String?> placeOfBirth = const Value.absent(),
    Value<String?> nationality = const Value.absent(),
    Value<String?> state = const Value.absent(),
    Value<String?> lga = const Value.absent(),
    Value<String?> village = const Value.absent(),
    Value<String?> homeAddress = const Value.absent(),
    Value<String?> currentAddress = const Value.absent(),
    Value<String?> occupation = const Value.absent(),
    Value<String?> company = const Value.absent(),
    Value<String?> phone = const Value.absent(),
    Value<String?> email = const Value.absent(),
    Value<String?> religion = const Value.absent(),
    Value<String?> tribe = const Value.absent(),
    String? maritalStatus,
    Value<String?> bloodGroup = const Value.absent(),
    Value<String?> genotype = const Value.absent(),
    Value<String?> biography = const Value.absent(),
    Value<String?> passport = const Value.absent(),
    Value<int?> fatherId = const Value.absent(),
    Value<int?> motherId = const Value.absent(),
    Value<int?> createdBy = const Value.absent(),
    String? status,
    Value<DateTime?> createdAt = const Value.absent(),
    Value<DateTime?> updatedAt = const Value.absent(),
    Value<DateTime?> lastSyncedAt = const Value.absent(),
  }) => PersonData(
    id: id ?? this.id,
    title: title.present ? title.value : this.title,
    firstName: firstName ?? this.firstName,
    middleName: middleName.present ? middleName.value : this.middleName,
    lastName: lastName ?? this.lastName,
    gender: gender ?? this.gender,
    dateOfBirth: dateOfBirth.present ? dateOfBirth.value : this.dateOfBirth,
    dateOfDeath: dateOfDeath.present ? dateOfDeath.value : this.dateOfDeath,
    placeOfBirth: placeOfBirth.present ? placeOfBirth.value : this.placeOfBirth,
    nationality: nationality.present ? nationality.value : this.nationality,
    state: state.present ? state.value : this.state,
    lga: lga.present ? lga.value : this.lga,
    village: village.present ? village.value : this.village,
    homeAddress: homeAddress.present ? homeAddress.value : this.homeAddress,
    currentAddress: currentAddress.present
        ? currentAddress.value
        : this.currentAddress,
    occupation: occupation.present ? occupation.value : this.occupation,
    company: company.present ? company.value : this.company,
    phone: phone.present ? phone.value : this.phone,
    email: email.present ? email.value : this.email,
    religion: religion.present ? religion.value : this.religion,
    tribe: tribe.present ? tribe.value : this.tribe,
    maritalStatus: maritalStatus ?? this.maritalStatus,
    bloodGroup: bloodGroup.present ? bloodGroup.value : this.bloodGroup,
    genotype: genotype.present ? genotype.value : this.genotype,
    biography: biography.present ? biography.value : this.biography,
    passport: passport.present ? passport.value : this.passport,
    fatherId: fatherId.present ? fatherId.value : this.fatherId,
    motherId: motherId.present ? motherId.value : this.motherId,
    createdBy: createdBy.present ? createdBy.value : this.createdBy,
    status: status ?? this.status,
    createdAt: createdAt.present ? createdAt.value : this.createdAt,
    updatedAt: updatedAt.present ? updatedAt.value : this.updatedAt,
    lastSyncedAt: lastSyncedAt.present ? lastSyncedAt.value : this.lastSyncedAt,
  );
  PersonData copyWithCompanion(PersonsCompanion data) {
    return PersonData(
      id: data.id.present ? data.id.value : this.id,
      title: data.title.present ? data.title.value : this.title,
      firstName: data.firstName.present ? data.firstName.value : this.firstName,
      middleName: data.middleName.present
          ? data.middleName.value
          : this.middleName,
      lastName: data.lastName.present ? data.lastName.value : this.lastName,
      gender: data.gender.present ? data.gender.value : this.gender,
      dateOfBirth: data.dateOfBirth.present
          ? data.dateOfBirth.value
          : this.dateOfBirth,
      dateOfDeath: data.dateOfDeath.present
          ? data.dateOfDeath.value
          : this.dateOfDeath,
      placeOfBirth: data.placeOfBirth.present
          ? data.placeOfBirth.value
          : this.placeOfBirth,
      nationality: data.nationality.present
          ? data.nationality.value
          : this.nationality,
      state: data.state.present ? data.state.value : this.state,
      lga: data.lga.present ? data.lga.value : this.lga,
      village: data.village.present ? data.village.value : this.village,
      homeAddress: data.homeAddress.present
          ? data.homeAddress.value
          : this.homeAddress,
      currentAddress: data.currentAddress.present
          ? data.currentAddress.value
          : this.currentAddress,
      occupation: data.occupation.present
          ? data.occupation.value
          : this.occupation,
      company: data.company.present ? data.company.value : this.company,
      phone: data.phone.present ? data.phone.value : this.phone,
      email: data.email.present ? data.email.value : this.email,
      religion: data.religion.present ? data.religion.value : this.religion,
      tribe: data.tribe.present ? data.tribe.value : this.tribe,
      maritalStatus: data.maritalStatus.present
          ? data.maritalStatus.value
          : this.maritalStatus,
      bloodGroup: data.bloodGroup.present
          ? data.bloodGroup.value
          : this.bloodGroup,
      genotype: data.genotype.present ? data.genotype.value : this.genotype,
      biography: data.biography.present ? data.biography.value : this.biography,
      passport: data.passport.present ? data.passport.value : this.passport,
      fatherId: data.fatherId.present ? data.fatherId.value : this.fatherId,
      motherId: data.motherId.present ? data.motherId.value : this.motherId,
      createdBy: data.createdBy.present ? data.createdBy.value : this.createdBy,
      status: data.status.present ? data.status.value : this.status,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      lastSyncedAt: data.lastSyncedAt.present
          ? data.lastSyncedAt.value
          : this.lastSyncedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PersonData(')
          ..write('id: $id, ')
          ..write('title: $title, ')
          ..write('firstName: $firstName, ')
          ..write('middleName: $middleName, ')
          ..write('lastName: $lastName, ')
          ..write('gender: $gender, ')
          ..write('dateOfBirth: $dateOfBirth, ')
          ..write('dateOfDeath: $dateOfDeath, ')
          ..write('placeOfBirth: $placeOfBirth, ')
          ..write('nationality: $nationality, ')
          ..write('state: $state, ')
          ..write('lga: $lga, ')
          ..write('village: $village, ')
          ..write('homeAddress: $homeAddress, ')
          ..write('currentAddress: $currentAddress, ')
          ..write('occupation: $occupation, ')
          ..write('company: $company, ')
          ..write('phone: $phone, ')
          ..write('email: $email, ')
          ..write('religion: $religion, ')
          ..write('tribe: $tribe, ')
          ..write('maritalStatus: $maritalStatus, ')
          ..write('bloodGroup: $bloodGroup, ')
          ..write('genotype: $genotype, ')
          ..write('biography: $biography, ')
          ..write('passport: $passport, ')
          ..write('fatherId: $fatherId, ')
          ..write('motherId: $motherId, ')
          ..write('createdBy: $createdBy, ')
          ..write('status: $status, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('lastSyncedAt: $lastSyncedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hashAll([
    id,
    title,
    firstName,
    middleName,
    lastName,
    gender,
    dateOfBirth,
    dateOfDeath,
    placeOfBirth,
    nationality,
    state,
    lga,
    village,
    homeAddress,
    currentAddress,
    occupation,
    company,
    phone,
    email,
    religion,
    tribe,
    maritalStatus,
    bloodGroup,
    genotype,
    biography,
    passport,
    fatherId,
    motherId,
    createdBy,
    status,
    createdAt,
    updatedAt,
    lastSyncedAt,
  ]);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PersonData &&
          other.id == this.id &&
          other.title == this.title &&
          other.firstName == this.firstName &&
          other.middleName == this.middleName &&
          other.lastName == this.lastName &&
          other.gender == this.gender &&
          other.dateOfBirth == this.dateOfBirth &&
          other.dateOfDeath == this.dateOfDeath &&
          other.placeOfBirth == this.placeOfBirth &&
          other.nationality == this.nationality &&
          other.state == this.state &&
          other.lga == this.lga &&
          other.village == this.village &&
          other.homeAddress == this.homeAddress &&
          other.currentAddress == this.currentAddress &&
          other.occupation == this.occupation &&
          other.company == this.company &&
          other.phone == this.phone &&
          other.email == this.email &&
          other.religion == this.religion &&
          other.tribe == this.tribe &&
          other.maritalStatus == this.maritalStatus &&
          other.bloodGroup == this.bloodGroup &&
          other.genotype == this.genotype &&
          other.biography == this.biography &&
          other.passport == this.passport &&
          other.fatherId == this.fatherId &&
          other.motherId == this.motherId &&
          other.createdBy == this.createdBy &&
          other.status == this.status &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.lastSyncedAt == this.lastSyncedAt);
}

class PersonsCompanion extends UpdateCompanion<PersonData> {
  final Value<int> id;
  final Value<String?> title;
  final Value<String> firstName;
  final Value<String?> middleName;
  final Value<String> lastName;
  final Value<String> gender;
  final Value<String?> dateOfBirth;
  final Value<String?> dateOfDeath;
  final Value<String?> placeOfBirth;
  final Value<String?> nationality;
  final Value<String?> state;
  final Value<String?> lga;
  final Value<String?> village;
  final Value<String?> homeAddress;
  final Value<String?> currentAddress;
  final Value<String?> occupation;
  final Value<String?> company;
  final Value<String?> phone;
  final Value<String?> email;
  final Value<String?> religion;
  final Value<String?> tribe;
  final Value<String> maritalStatus;
  final Value<String?> bloodGroup;
  final Value<String?> genotype;
  final Value<String?> biography;
  final Value<String?> passport;
  final Value<int?> fatherId;
  final Value<int?> motherId;
  final Value<int?> createdBy;
  final Value<String> status;
  final Value<DateTime?> createdAt;
  final Value<DateTime?> updatedAt;
  final Value<DateTime?> lastSyncedAt;
  const PersonsCompanion({
    this.id = const Value.absent(),
    this.title = const Value.absent(),
    this.firstName = const Value.absent(),
    this.middleName = const Value.absent(),
    this.lastName = const Value.absent(),
    this.gender = const Value.absent(),
    this.dateOfBirth = const Value.absent(),
    this.dateOfDeath = const Value.absent(),
    this.placeOfBirth = const Value.absent(),
    this.nationality = const Value.absent(),
    this.state = const Value.absent(),
    this.lga = const Value.absent(),
    this.village = const Value.absent(),
    this.homeAddress = const Value.absent(),
    this.currentAddress = const Value.absent(),
    this.occupation = const Value.absent(),
    this.company = const Value.absent(),
    this.phone = const Value.absent(),
    this.email = const Value.absent(),
    this.religion = const Value.absent(),
    this.tribe = const Value.absent(),
    this.maritalStatus = const Value.absent(),
    this.bloodGroup = const Value.absent(),
    this.genotype = const Value.absent(),
    this.biography = const Value.absent(),
    this.passport = const Value.absent(),
    this.fatherId = const Value.absent(),
    this.motherId = const Value.absent(),
    this.createdBy = const Value.absent(),
    this.status = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.lastSyncedAt = const Value.absent(),
  });
  PersonsCompanion.insert({
    this.id = const Value.absent(),
    this.title = const Value.absent(),
    required String firstName,
    this.middleName = const Value.absent(),
    required String lastName,
    required String gender,
    this.dateOfBirth = const Value.absent(),
    this.dateOfDeath = const Value.absent(),
    this.placeOfBirth = const Value.absent(),
    this.nationality = const Value.absent(),
    this.state = const Value.absent(),
    this.lga = const Value.absent(),
    this.village = const Value.absent(),
    this.homeAddress = const Value.absent(),
    this.currentAddress = const Value.absent(),
    this.occupation = const Value.absent(),
    this.company = const Value.absent(),
    this.phone = const Value.absent(),
    this.email = const Value.absent(),
    this.religion = const Value.absent(),
    this.tribe = const Value.absent(),
    required String maritalStatus,
    this.bloodGroup = const Value.absent(),
    this.genotype = const Value.absent(),
    this.biography = const Value.absent(),
    this.passport = const Value.absent(),
    this.fatherId = const Value.absent(),
    this.motherId = const Value.absent(),
    this.createdBy = const Value.absent(),
    required String status,
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.lastSyncedAt = const Value.absent(),
  }) : firstName = Value(firstName),
       lastName = Value(lastName),
       gender = Value(gender),
       maritalStatus = Value(maritalStatus),
       status = Value(status);
  static Insertable<PersonData> custom({
    Expression<int>? id,
    Expression<String>? title,
    Expression<String>? firstName,
    Expression<String>? middleName,
    Expression<String>? lastName,
    Expression<String>? gender,
    Expression<String>? dateOfBirth,
    Expression<String>? dateOfDeath,
    Expression<String>? placeOfBirth,
    Expression<String>? nationality,
    Expression<String>? state,
    Expression<String>? lga,
    Expression<String>? village,
    Expression<String>? homeAddress,
    Expression<String>? currentAddress,
    Expression<String>? occupation,
    Expression<String>? company,
    Expression<String>? phone,
    Expression<String>? email,
    Expression<String>? religion,
    Expression<String>? tribe,
    Expression<String>? maritalStatus,
    Expression<String>? bloodGroup,
    Expression<String>? genotype,
    Expression<String>? biography,
    Expression<String>? passport,
    Expression<int>? fatherId,
    Expression<int>? motherId,
    Expression<int>? createdBy,
    Expression<String>? status,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<DateTime>? lastSyncedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (title != null) 'title': title,
      if (firstName != null) 'first_name': firstName,
      if (middleName != null) 'middle_name': middleName,
      if (lastName != null) 'last_name': lastName,
      if (gender != null) 'gender': gender,
      if (dateOfBirth != null) 'date_of_birth': dateOfBirth,
      if (dateOfDeath != null) 'date_of_death': dateOfDeath,
      if (placeOfBirth != null) 'place_of_birth': placeOfBirth,
      if (nationality != null) 'nationality': nationality,
      if (state != null) 'state': state,
      if (lga != null) 'lga': lga,
      if (village != null) 'village': village,
      if (homeAddress != null) 'home_address': homeAddress,
      if (currentAddress != null) 'current_address': currentAddress,
      if (occupation != null) 'occupation': occupation,
      if (company != null) 'company': company,
      if (phone != null) 'phone': phone,
      if (email != null) 'email': email,
      if (religion != null) 'religion': religion,
      if (tribe != null) 'tribe': tribe,
      if (maritalStatus != null) 'marital_status': maritalStatus,
      if (bloodGroup != null) 'blood_group': bloodGroup,
      if (genotype != null) 'genotype': genotype,
      if (biography != null) 'biography': biography,
      if (passport != null) 'passport': passport,
      if (fatherId != null) 'father_id': fatherId,
      if (motherId != null) 'mother_id': motherId,
      if (createdBy != null) 'created_by': createdBy,
      if (status != null) 'status': status,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (lastSyncedAt != null) 'last_synced_at': lastSyncedAt,
    });
  }

  PersonsCompanion copyWith({
    Value<int>? id,
    Value<String?>? title,
    Value<String>? firstName,
    Value<String?>? middleName,
    Value<String>? lastName,
    Value<String>? gender,
    Value<String?>? dateOfBirth,
    Value<String?>? dateOfDeath,
    Value<String?>? placeOfBirth,
    Value<String?>? nationality,
    Value<String?>? state,
    Value<String?>? lga,
    Value<String?>? village,
    Value<String?>? homeAddress,
    Value<String?>? currentAddress,
    Value<String?>? occupation,
    Value<String?>? company,
    Value<String?>? phone,
    Value<String?>? email,
    Value<String?>? religion,
    Value<String?>? tribe,
    Value<String>? maritalStatus,
    Value<String?>? bloodGroup,
    Value<String?>? genotype,
    Value<String?>? biography,
    Value<String?>? passport,
    Value<int?>? fatherId,
    Value<int?>? motherId,
    Value<int?>? createdBy,
    Value<String>? status,
    Value<DateTime?>? createdAt,
    Value<DateTime?>? updatedAt,
    Value<DateTime?>? lastSyncedAt,
  }) {
    return PersonsCompanion(
      id: id ?? this.id,
      title: title ?? this.title,
      firstName: firstName ?? this.firstName,
      middleName: middleName ?? this.middleName,
      lastName: lastName ?? this.lastName,
      gender: gender ?? this.gender,
      dateOfBirth: dateOfBirth ?? this.dateOfBirth,
      dateOfDeath: dateOfDeath ?? this.dateOfDeath,
      placeOfBirth: placeOfBirth ?? this.placeOfBirth,
      nationality: nationality ?? this.nationality,
      state: state ?? this.state,
      lga: lga ?? this.lga,
      village: village ?? this.village,
      homeAddress: homeAddress ?? this.homeAddress,
      currentAddress: currentAddress ?? this.currentAddress,
      occupation: occupation ?? this.occupation,
      company: company ?? this.company,
      phone: phone ?? this.phone,
      email: email ?? this.email,
      religion: religion ?? this.religion,
      tribe: tribe ?? this.tribe,
      maritalStatus: maritalStatus ?? this.maritalStatus,
      bloodGroup: bloodGroup ?? this.bloodGroup,
      genotype: genotype ?? this.genotype,
      biography: biography ?? this.biography,
      passport: passport ?? this.passport,
      fatherId: fatherId ?? this.fatherId,
      motherId: motherId ?? this.motherId,
      createdBy: createdBy ?? this.createdBy,
      status: status ?? this.status,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      lastSyncedAt: lastSyncedAt ?? this.lastSyncedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (firstName.present) {
      map['first_name'] = Variable<String>(firstName.value);
    }
    if (middleName.present) {
      map['middle_name'] = Variable<String>(middleName.value);
    }
    if (lastName.present) {
      map['last_name'] = Variable<String>(lastName.value);
    }
    if (gender.present) {
      map['gender'] = Variable<String>(gender.value);
    }
    if (dateOfBirth.present) {
      map['date_of_birth'] = Variable<String>(dateOfBirth.value);
    }
    if (dateOfDeath.present) {
      map['date_of_death'] = Variable<String>(dateOfDeath.value);
    }
    if (placeOfBirth.present) {
      map['place_of_birth'] = Variable<String>(placeOfBirth.value);
    }
    if (nationality.present) {
      map['nationality'] = Variable<String>(nationality.value);
    }
    if (state.present) {
      map['state'] = Variable<String>(state.value);
    }
    if (lga.present) {
      map['lga'] = Variable<String>(lga.value);
    }
    if (village.present) {
      map['village'] = Variable<String>(village.value);
    }
    if (homeAddress.present) {
      map['home_address'] = Variable<String>(homeAddress.value);
    }
    if (currentAddress.present) {
      map['current_address'] = Variable<String>(currentAddress.value);
    }
    if (occupation.present) {
      map['occupation'] = Variable<String>(occupation.value);
    }
    if (company.present) {
      map['company'] = Variable<String>(company.value);
    }
    if (phone.present) {
      map['phone'] = Variable<String>(phone.value);
    }
    if (email.present) {
      map['email'] = Variable<String>(email.value);
    }
    if (religion.present) {
      map['religion'] = Variable<String>(religion.value);
    }
    if (tribe.present) {
      map['tribe'] = Variable<String>(tribe.value);
    }
    if (maritalStatus.present) {
      map['marital_status'] = Variable<String>(maritalStatus.value);
    }
    if (bloodGroup.present) {
      map['blood_group'] = Variable<String>(bloodGroup.value);
    }
    if (genotype.present) {
      map['genotype'] = Variable<String>(genotype.value);
    }
    if (biography.present) {
      map['biography'] = Variable<String>(biography.value);
    }
    if (passport.present) {
      map['passport'] = Variable<String>(passport.value);
    }
    if (fatherId.present) {
      map['father_id'] = Variable<int>(fatherId.value);
    }
    if (motherId.present) {
      map['mother_id'] = Variable<int>(motherId.value);
    }
    if (createdBy.present) {
      map['created_by'] = Variable<int>(createdBy.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (lastSyncedAt.present) {
      map['last_synced_at'] = Variable<DateTime>(lastSyncedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PersonsCompanion(')
          ..write('id: $id, ')
          ..write('title: $title, ')
          ..write('firstName: $firstName, ')
          ..write('middleName: $middleName, ')
          ..write('lastName: $lastName, ')
          ..write('gender: $gender, ')
          ..write('dateOfBirth: $dateOfBirth, ')
          ..write('dateOfDeath: $dateOfDeath, ')
          ..write('placeOfBirth: $placeOfBirth, ')
          ..write('nationality: $nationality, ')
          ..write('state: $state, ')
          ..write('lga: $lga, ')
          ..write('village: $village, ')
          ..write('homeAddress: $homeAddress, ')
          ..write('currentAddress: $currentAddress, ')
          ..write('occupation: $occupation, ')
          ..write('company: $company, ')
          ..write('phone: $phone, ')
          ..write('email: $email, ')
          ..write('religion: $religion, ')
          ..write('tribe: $tribe, ')
          ..write('maritalStatus: $maritalStatus, ')
          ..write('bloodGroup: $bloodGroup, ')
          ..write('genotype: $genotype, ')
          ..write('biography: $biography, ')
          ..write('passport: $passport, ')
          ..write('fatherId: $fatherId, ')
          ..write('motherId: $motherId, ')
          ..write('createdBy: $createdBy, ')
          ..write('status: $status, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('lastSyncedAt: $lastSyncedAt')
          ..write(')'))
        .toString();
  }
}

class $LocalProfilesTable extends LocalProfiles
    with TableInfo<$LocalProfilesTable, LocalProfileData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $LocalProfilesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _personIdMeta = const VerificationMeta(
    'personId',
  );
  @override
  late final GeneratedColumn<int> personId = GeneratedColumn<int>(
    'person_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _tokenMeta = const VerificationMeta('token');
  @override
  late final GeneratedColumn<String> token = GeneratedColumn<String>(
    'token',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [id, personId, token, updatedAt];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'local_profiles';
  @override
  VerificationContext validateIntegrity(
    Insertable<LocalProfileData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('person_id')) {
      context.handle(
        _personIdMeta,
        personId.isAcceptableOrUnknown(data['person_id']!, _personIdMeta),
      );
    } else if (isInserting) {
      context.missing(_personIdMeta);
    }
    if (data.containsKey('token')) {
      context.handle(
        _tokenMeta,
        token.isAcceptableOrUnknown(data['token']!, _tokenMeta),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  LocalProfileData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return LocalProfileData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      personId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}person_id'],
      )!,
      token: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}token'],
      ),
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      ),
    );
  }

  @override
  $LocalProfilesTable createAlias(String alias) {
    return $LocalProfilesTable(attachedDatabase, alias);
  }
}

class LocalProfileData extends DataClass
    implements Insertable<LocalProfileData> {
  final int id;
  final int personId;
  final String? token;
  final DateTime? updatedAt;
  const LocalProfileData({
    required this.id,
    required this.personId,
    this.token,
    this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['person_id'] = Variable<int>(personId);
    if (!nullToAbsent || token != null) {
      map['token'] = Variable<String>(token);
    }
    if (!nullToAbsent || updatedAt != null) {
      map['updated_at'] = Variable<DateTime>(updatedAt);
    }
    return map;
  }

  LocalProfilesCompanion toCompanion(bool nullToAbsent) {
    return LocalProfilesCompanion(
      id: Value(id),
      personId: Value(personId),
      token: token == null && nullToAbsent
          ? const Value.absent()
          : Value(token),
      updatedAt: updatedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(updatedAt),
    );
  }

  factory LocalProfileData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return LocalProfileData(
      id: serializer.fromJson<int>(json['id']),
      personId: serializer.fromJson<int>(json['personId']),
      token: serializer.fromJson<String?>(json['token']),
      updatedAt: serializer.fromJson<DateTime?>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'personId': serializer.toJson<int>(personId),
      'token': serializer.toJson<String?>(token),
      'updatedAt': serializer.toJson<DateTime?>(updatedAt),
    };
  }

  LocalProfileData copyWith({
    int? id,
    int? personId,
    Value<String?> token = const Value.absent(),
    Value<DateTime?> updatedAt = const Value.absent(),
  }) => LocalProfileData(
    id: id ?? this.id,
    personId: personId ?? this.personId,
    token: token.present ? token.value : this.token,
    updatedAt: updatedAt.present ? updatedAt.value : this.updatedAt,
  );
  LocalProfileData copyWithCompanion(LocalProfilesCompanion data) {
    return LocalProfileData(
      id: data.id.present ? data.id.value : this.id,
      personId: data.personId.present ? data.personId.value : this.personId,
      token: data.token.present ? data.token.value : this.token,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('LocalProfileData(')
          ..write('id: $id, ')
          ..write('personId: $personId, ')
          ..write('token: $token, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, personId, token, updatedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is LocalProfileData &&
          other.id == this.id &&
          other.personId == this.personId &&
          other.token == this.token &&
          other.updatedAt == this.updatedAt);
}

class LocalProfilesCompanion extends UpdateCompanion<LocalProfileData> {
  final Value<int> id;
  final Value<int> personId;
  final Value<String?> token;
  final Value<DateTime?> updatedAt;
  const LocalProfilesCompanion({
    this.id = const Value.absent(),
    this.personId = const Value.absent(),
    this.token = const Value.absent(),
    this.updatedAt = const Value.absent(),
  });
  LocalProfilesCompanion.insert({
    this.id = const Value.absent(),
    required int personId,
    this.token = const Value.absent(),
    this.updatedAt = const Value.absent(),
  }) : personId = Value(personId);
  static Insertable<LocalProfileData> custom({
    Expression<int>? id,
    Expression<int>? personId,
    Expression<String>? token,
    Expression<DateTime>? updatedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (personId != null) 'person_id': personId,
      if (token != null) 'token': token,
      if (updatedAt != null) 'updated_at': updatedAt,
    });
  }

  LocalProfilesCompanion copyWith({
    Value<int>? id,
    Value<int>? personId,
    Value<String?>? token,
    Value<DateTime?>? updatedAt,
  }) {
    return LocalProfilesCompanion(
      id: id ?? this.id,
      personId: personId ?? this.personId,
      token: token ?? this.token,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (personId.present) {
      map['person_id'] = Variable<int>(personId.value);
    }
    if (token.present) {
      map['token'] = Variable<String>(token.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('LocalProfilesCompanion(')
          ..write('id: $id, ')
          ..write('personId: $personId, ')
          ..write('token: $token, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $EventsTable events = $EventsTable(this);
  late final $GalleriesTable galleries = $GalleriesTable(this);
  late final $DocumentariesTable documentaries = $DocumentariesTable(this);
  late final $PersonsTable persons = $PersonsTable(this);
  late final $LocalProfilesTable localProfiles = $LocalProfilesTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    events,
    galleries,
    documentaries,
    persons,
    localProfiles,
  ];
}

typedef $$EventsTableCreateCompanionBuilder =
    EventsCompanion Function({
      Value<int> id,
      required String title,
      required String type,
      Value<String?> description,
      required DateTime startsAt,
      Value<DateTime?> endsAt,
      Value<String?> location,
      required String status,
      Value<int?> createdBy,
      Value<int?> creatorId,
      Value<String?> creatorName,
      Value<String?> creatorEmail,
      Value<int> attendingCount,
      Value<int> maybeCount,
      Value<int> declinedCount,
      Value<int> totalRsvp,
      Value<String?> userRsvpStatus,
      required DateTime createdAt,
      required DateTime updatedAt,
      Value<DateTime?> lastSyncedAt,
    });
typedef $$EventsTableUpdateCompanionBuilder =
    EventsCompanion Function({
      Value<int> id,
      Value<String> title,
      Value<String> type,
      Value<String?> description,
      Value<DateTime> startsAt,
      Value<DateTime?> endsAt,
      Value<String?> location,
      Value<String> status,
      Value<int?> createdBy,
      Value<int?> creatorId,
      Value<String?> creatorName,
      Value<String?> creatorEmail,
      Value<int> attendingCount,
      Value<int> maybeCount,
      Value<int> declinedCount,
      Value<int> totalRsvp,
      Value<String?> userRsvpStatus,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<DateTime?> lastSyncedAt,
    });

class $$EventsTableFilterComposer
    extends Composer<_$AppDatabase, $EventsTable> {
  $$EventsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get type => $composableBuilder(
    column: $table.type,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get startsAt => $composableBuilder(
    column: $table.startsAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get endsAt => $composableBuilder(
    column: $table.endsAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get location => $composableBuilder(
    column: $table.location,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get createdBy => $composableBuilder(
    column: $table.createdBy,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get creatorId => $composableBuilder(
    column: $table.creatorId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get creatorName => $composableBuilder(
    column: $table.creatorName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get creatorEmail => $composableBuilder(
    column: $table.creatorEmail,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get attendingCount => $composableBuilder(
    column: $table.attendingCount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get maybeCount => $composableBuilder(
    column: $table.maybeCount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get declinedCount => $composableBuilder(
    column: $table.declinedCount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get totalRsvp => $composableBuilder(
    column: $table.totalRsvp,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get userRsvpStatus => $composableBuilder(
    column: $table.userRsvpStatus,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get lastSyncedAt => $composableBuilder(
    column: $table.lastSyncedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$EventsTableOrderingComposer
    extends Composer<_$AppDatabase, $EventsTable> {
  $$EventsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get type => $composableBuilder(
    column: $table.type,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get startsAt => $composableBuilder(
    column: $table.startsAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get endsAt => $composableBuilder(
    column: $table.endsAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get location => $composableBuilder(
    column: $table.location,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get createdBy => $composableBuilder(
    column: $table.createdBy,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get creatorId => $composableBuilder(
    column: $table.creatorId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get creatorName => $composableBuilder(
    column: $table.creatorName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get creatorEmail => $composableBuilder(
    column: $table.creatorEmail,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get attendingCount => $composableBuilder(
    column: $table.attendingCount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get maybeCount => $composableBuilder(
    column: $table.maybeCount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get declinedCount => $composableBuilder(
    column: $table.declinedCount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get totalRsvp => $composableBuilder(
    column: $table.totalRsvp,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get userRsvpStatus => $composableBuilder(
    column: $table.userRsvpStatus,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get lastSyncedAt => $composableBuilder(
    column: $table.lastSyncedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$EventsTableAnnotationComposer
    extends Composer<_$AppDatabase, $EventsTable> {
  $$EventsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<String> get type =>
      $composableBuilder(column: $table.type, builder: (column) => column);

  GeneratedColumn<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get startsAt =>
      $composableBuilder(column: $table.startsAt, builder: (column) => column);

  GeneratedColumn<DateTime> get endsAt =>
      $composableBuilder(column: $table.endsAt, builder: (column) => column);

  GeneratedColumn<String> get location =>
      $composableBuilder(column: $table.location, builder: (column) => column);

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<int> get createdBy =>
      $composableBuilder(column: $table.createdBy, builder: (column) => column);

  GeneratedColumn<int> get creatorId =>
      $composableBuilder(column: $table.creatorId, builder: (column) => column);

  GeneratedColumn<String> get creatorName => $composableBuilder(
    column: $table.creatorName,
    builder: (column) => column,
  );

  GeneratedColumn<String> get creatorEmail => $composableBuilder(
    column: $table.creatorEmail,
    builder: (column) => column,
  );

  GeneratedColumn<int> get attendingCount => $composableBuilder(
    column: $table.attendingCount,
    builder: (column) => column,
  );

  GeneratedColumn<int> get maybeCount => $composableBuilder(
    column: $table.maybeCount,
    builder: (column) => column,
  );

  GeneratedColumn<int> get declinedCount => $composableBuilder(
    column: $table.declinedCount,
    builder: (column) => column,
  );

  GeneratedColumn<int> get totalRsvp =>
      $composableBuilder(column: $table.totalRsvp, builder: (column) => column);

  GeneratedColumn<String> get userRsvpStatus => $composableBuilder(
    column: $table.userRsvpStatus,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get lastSyncedAt => $composableBuilder(
    column: $table.lastSyncedAt,
    builder: (column) => column,
  );
}

class $$EventsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $EventsTable,
          EventData,
          $$EventsTableFilterComposer,
          $$EventsTableOrderingComposer,
          $$EventsTableAnnotationComposer,
          $$EventsTableCreateCompanionBuilder,
          $$EventsTableUpdateCompanionBuilder,
          (EventData, BaseReferences<_$AppDatabase, $EventsTable, EventData>),
          EventData,
          PrefetchHooks Function()
        > {
  $$EventsTableTableManager(_$AppDatabase db, $EventsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$EventsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$EventsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$EventsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> title = const Value.absent(),
                Value<String> type = const Value.absent(),
                Value<String?> description = const Value.absent(),
                Value<DateTime> startsAt = const Value.absent(),
                Value<DateTime?> endsAt = const Value.absent(),
                Value<String?> location = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<int?> createdBy = const Value.absent(),
                Value<int?> creatorId = const Value.absent(),
                Value<String?> creatorName = const Value.absent(),
                Value<String?> creatorEmail = const Value.absent(),
                Value<int> attendingCount = const Value.absent(),
                Value<int> maybeCount = const Value.absent(),
                Value<int> declinedCount = const Value.absent(),
                Value<int> totalRsvp = const Value.absent(),
                Value<String?> userRsvpStatus = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<DateTime?> lastSyncedAt = const Value.absent(),
              }) => EventsCompanion(
                id: id,
                title: title,
                type: type,
                description: description,
                startsAt: startsAt,
                endsAt: endsAt,
                location: location,
                status: status,
                createdBy: createdBy,
                creatorId: creatorId,
                creatorName: creatorName,
                creatorEmail: creatorEmail,
                attendingCount: attendingCount,
                maybeCount: maybeCount,
                declinedCount: declinedCount,
                totalRsvp: totalRsvp,
                userRsvpStatus: userRsvpStatus,
                createdAt: createdAt,
                updatedAt: updatedAt,
                lastSyncedAt: lastSyncedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String title,
                required String type,
                Value<String?> description = const Value.absent(),
                required DateTime startsAt,
                Value<DateTime?> endsAt = const Value.absent(),
                Value<String?> location = const Value.absent(),
                required String status,
                Value<int?> createdBy = const Value.absent(),
                Value<int?> creatorId = const Value.absent(),
                Value<String?> creatorName = const Value.absent(),
                Value<String?> creatorEmail = const Value.absent(),
                Value<int> attendingCount = const Value.absent(),
                Value<int> maybeCount = const Value.absent(),
                Value<int> declinedCount = const Value.absent(),
                Value<int> totalRsvp = const Value.absent(),
                Value<String?> userRsvpStatus = const Value.absent(),
                required DateTime createdAt,
                required DateTime updatedAt,
                Value<DateTime?> lastSyncedAt = const Value.absent(),
              }) => EventsCompanion.insert(
                id: id,
                title: title,
                type: type,
                description: description,
                startsAt: startsAt,
                endsAt: endsAt,
                location: location,
                status: status,
                createdBy: createdBy,
                creatorId: creatorId,
                creatorName: creatorName,
                creatorEmail: creatorEmail,
                attendingCount: attendingCount,
                maybeCount: maybeCount,
                declinedCount: declinedCount,
                totalRsvp: totalRsvp,
                userRsvpStatus: userRsvpStatus,
                createdAt: createdAt,
                updatedAt: updatedAt,
                lastSyncedAt: lastSyncedAt,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$EventsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $EventsTable,
      EventData,
      $$EventsTableFilterComposer,
      $$EventsTableOrderingComposer,
      $$EventsTableAnnotationComposer,
      $$EventsTableCreateCompanionBuilder,
      $$EventsTableUpdateCompanionBuilder,
      (EventData, BaseReferences<_$AppDatabase, $EventsTable, EventData>),
      EventData,
      PrefetchHooks Function()
    >;
typedef $$GalleriesTableCreateCompanionBuilder =
    GalleriesCompanion Function({
      Value<int> id,
      Value<int?> personId,
      required String title,
      Value<String?> description,
      Value<String?> coverPhoto,
      required List<String> photos,
      Value<DateTime?> createdAt,
      Value<DateTime?> updatedAt,
      Value<DateTime?> lastSyncedAt,
    });
typedef $$GalleriesTableUpdateCompanionBuilder =
    GalleriesCompanion Function({
      Value<int> id,
      Value<int?> personId,
      Value<String> title,
      Value<String?> description,
      Value<String?> coverPhoto,
      Value<List<String>> photos,
      Value<DateTime?> createdAt,
      Value<DateTime?> updatedAt,
      Value<DateTime?> lastSyncedAt,
    });

class $$GalleriesTableFilterComposer
    extends Composer<_$AppDatabase, $GalleriesTable> {
  $$GalleriesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get personId => $composableBuilder(
    column: $table.personId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get coverPhoto => $composableBuilder(
    column: $table.coverPhoto,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<List<String>, List<String>, String>
  get photos => $composableBuilder(
    column: $table.photos,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get lastSyncedAt => $composableBuilder(
    column: $table.lastSyncedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$GalleriesTableOrderingComposer
    extends Composer<_$AppDatabase, $GalleriesTable> {
  $$GalleriesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get personId => $composableBuilder(
    column: $table.personId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get coverPhoto => $composableBuilder(
    column: $table.coverPhoto,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get photos => $composableBuilder(
    column: $table.photos,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get lastSyncedAt => $composableBuilder(
    column: $table.lastSyncedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$GalleriesTableAnnotationComposer
    extends Composer<_$AppDatabase, $GalleriesTable> {
  $$GalleriesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get personId =>
      $composableBuilder(column: $table.personId, builder: (column) => column);

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => column,
  );

  GeneratedColumn<String> get coverPhoto => $composableBuilder(
    column: $table.coverPhoto,
    builder: (column) => column,
  );

  GeneratedColumnWithTypeConverter<List<String>, String> get photos =>
      $composableBuilder(column: $table.photos, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get lastSyncedAt => $composableBuilder(
    column: $table.lastSyncedAt,
    builder: (column) => column,
  );
}

class $$GalleriesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $GalleriesTable,
          GalleryData,
          $$GalleriesTableFilterComposer,
          $$GalleriesTableOrderingComposer,
          $$GalleriesTableAnnotationComposer,
          $$GalleriesTableCreateCompanionBuilder,
          $$GalleriesTableUpdateCompanionBuilder,
          (
            GalleryData,
            BaseReferences<_$AppDatabase, $GalleriesTable, GalleryData>,
          ),
          GalleryData,
          PrefetchHooks Function()
        > {
  $$GalleriesTableTableManager(_$AppDatabase db, $GalleriesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$GalleriesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$GalleriesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$GalleriesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int?> personId = const Value.absent(),
                Value<String> title = const Value.absent(),
                Value<String?> description = const Value.absent(),
                Value<String?> coverPhoto = const Value.absent(),
                Value<List<String>> photos = const Value.absent(),
                Value<DateTime?> createdAt = const Value.absent(),
                Value<DateTime?> updatedAt = const Value.absent(),
                Value<DateTime?> lastSyncedAt = const Value.absent(),
              }) => GalleriesCompanion(
                id: id,
                personId: personId,
                title: title,
                description: description,
                coverPhoto: coverPhoto,
                photos: photos,
                createdAt: createdAt,
                updatedAt: updatedAt,
                lastSyncedAt: lastSyncedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int?> personId = const Value.absent(),
                required String title,
                Value<String?> description = const Value.absent(),
                Value<String?> coverPhoto = const Value.absent(),
                required List<String> photos,
                Value<DateTime?> createdAt = const Value.absent(),
                Value<DateTime?> updatedAt = const Value.absent(),
                Value<DateTime?> lastSyncedAt = const Value.absent(),
              }) => GalleriesCompanion.insert(
                id: id,
                personId: personId,
                title: title,
                description: description,
                coverPhoto: coverPhoto,
                photos: photos,
                createdAt: createdAt,
                updatedAt: updatedAt,
                lastSyncedAt: lastSyncedAt,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$GalleriesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $GalleriesTable,
      GalleryData,
      $$GalleriesTableFilterComposer,
      $$GalleriesTableOrderingComposer,
      $$GalleriesTableAnnotationComposer,
      $$GalleriesTableCreateCompanionBuilder,
      $$GalleriesTableUpdateCompanionBuilder,
      (
        GalleryData,
        BaseReferences<_$AppDatabase, $GalleriesTable, GalleryData>,
      ),
      GalleryData,
      PrefetchHooks Function()
    >;
typedef $$DocumentariesTableCreateCompanionBuilder =
    DocumentariesCompanion Function({
      Value<int> id,
      Value<int?> personId,
      required String title,
      Value<String?> content,
      required List<String> photos,
      Value<String?> videoUrl,
      Value<String?> document,
      Value<String?> publishedDate,
      Value<String?> status,
      Value<DateTime?> createdAt,
      Value<DateTime?> updatedAt,
      Value<DateTime?> lastSyncedAt,
    });
typedef $$DocumentariesTableUpdateCompanionBuilder =
    DocumentariesCompanion Function({
      Value<int> id,
      Value<int?> personId,
      Value<String> title,
      Value<String?> content,
      Value<List<String>> photos,
      Value<String?> videoUrl,
      Value<String?> document,
      Value<String?> publishedDate,
      Value<String?> status,
      Value<DateTime?> createdAt,
      Value<DateTime?> updatedAt,
      Value<DateTime?> lastSyncedAt,
    });

class $$DocumentariesTableFilterComposer
    extends Composer<_$AppDatabase, $DocumentariesTable> {
  $$DocumentariesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get personId => $composableBuilder(
    column: $table.personId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get content => $composableBuilder(
    column: $table.content,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<List<String>, List<String>, String>
  get photos => $composableBuilder(
    column: $table.photos,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnFilters<String> get videoUrl => $composableBuilder(
    column: $table.videoUrl,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get document => $composableBuilder(
    column: $table.document,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get publishedDate => $composableBuilder(
    column: $table.publishedDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get lastSyncedAt => $composableBuilder(
    column: $table.lastSyncedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$DocumentariesTableOrderingComposer
    extends Composer<_$AppDatabase, $DocumentariesTable> {
  $$DocumentariesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get personId => $composableBuilder(
    column: $table.personId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get content => $composableBuilder(
    column: $table.content,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get photos => $composableBuilder(
    column: $table.photos,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get videoUrl => $composableBuilder(
    column: $table.videoUrl,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get document => $composableBuilder(
    column: $table.document,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get publishedDate => $composableBuilder(
    column: $table.publishedDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get lastSyncedAt => $composableBuilder(
    column: $table.lastSyncedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$DocumentariesTableAnnotationComposer
    extends Composer<_$AppDatabase, $DocumentariesTable> {
  $$DocumentariesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get personId =>
      $composableBuilder(column: $table.personId, builder: (column) => column);

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<String> get content =>
      $composableBuilder(column: $table.content, builder: (column) => column);

  GeneratedColumnWithTypeConverter<List<String>, String> get photos =>
      $composableBuilder(column: $table.photos, builder: (column) => column);

  GeneratedColumn<String> get videoUrl =>
      $composableBuilder(column: $table.videoUrl, builder: (column) => column);

  GeneratedColumn<String> get document =>
      $composableBuilder(column: $table.document, builder: (column) => column);

  GeneratedColumn<String> get publishedDate => $composableBuilder(
    column: $table.publishedDate,
    builder: (column) => column,
  );

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get lastSyncedAt => $composableBuilder(
    column: $table.lastSyncedAt,
    builder: (column) => column,
  );
}

class $$DocumentariesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $DocumentariesTable,
          DocumentaryData,
          $$DocumentariesTableFilterComposer,
          $$DocumentariesTableOrderingComposer,
          $$DocumentariesTableAnnotationComposer,
          $$DocumentariesTableCreateCompanionBuilder,
          $$DocumentariesTableUpdateCompanionBuilder,
          (
            DocumentaryData,
            BaseReferences<_$AppDatabase, $DocumentariesTable, DocumentaryData>,
          ),
          DocumentaryData,
          PrefetchHooks Function()
        > {
  $$DocumentariesTableTableManager(_$AppDatabase db, $DocumentariesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$DocumentariesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$DocumentariesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$DocumentariesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int?> personId = const Value.absent(),
                Value<String> title = const Value.absent(),
                Value<String?> content = const Value.absent(),
                Value<List<String>> photos = const Value.absent(),
                Value<String?> videoUrl = const Value.absent(),
                Value<String?> document = const Value.absent(),
                Value<String?> publishedDate = const Value.absent(),
                Value<String?> status = const Value.absent(),
                Value<DateTime?> createdAt = const Value.absent(),
                Value<DateTime?> updatedAt = const Value.absent(),
                Value<DateTime?> lastSyncedAt = const Value.absent(),
              }) => DocumentariesCompanion(
                id: id,
                personId: personId,
                title: title,
                content: content,
                photos: photos,
                videoUrl: videoUrl,
                document: document,
                publishedDate: publishedDate,
                status: status,
                createdAt: createdAt,
                updatedAt: updatedAt,
                lastSyncedAt: lastSyncedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int?> personId = const Value.absent(),
                required String title,
                Value<String?> content = const Value.absent(),
                required List<String> photos,
                Value<String?> videoUrl = const Value.absent(),
                Value<String?> document = const Value.absent(),
                Value<String?> publishedDate = const Value.absent(),
                Value<String?> status = const Value.absent(),
                Value<DateTime?> createdAt = const Value.absent(),
                Value<DateTime?> updatedAt = const Value.absent(),
                Value<DateTime?> lastSyncedAt = const Value.absent(),
              }) => DocumentariesCompanion.insert(
                id: id,
                personId: personId,
                title: title,
                content: content,
                photos: photos,
                videoUrl: videoUrl,
                document: document,
                publishedDate: publishedDate,
                status: status,
                createdAt: createdAt,
                updatedAt: updatedAt,
                lastSyncedAt: lastSyncedAt,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$DocumentariesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $DocumentariesTable,
      DocumentaryData,
      $$DocumentariesTableFilterComposer,
      $$DocumentariesTableOrderingComposer,
      $$DocumentariesTableAnnotationComposer,
      $$DocumentariesTableCreateCompanionBuilder,
      $$DocumentariesTableUpdateCompanionBuilder,
      (
        DocumentaryData,
        BaseReferences<_$AppDatabase, $DocumentariesTable, DocumentaryData>,
      ),
      DocumentaryData,
      PrefetchHooks Function()
    >;
typedef $$PersonsTableCreateCompanionBuilder =
    PersonsCompanion Function({
      Value<int> id,
      Value<String?> title,
      required String firstName,
      Value<String?> middleName,
      required String lastName,
      required String gender,
      Value<String?> dateOfBirth,
      Value<String?> dateOfDeath,
      Value<String?> placeOfBirth,
      Value<String?> nationality,
      Value<String?> state,
      Value<String?> lga,
      Value<String?> village,
      Value<String?> homeAddress,
      Value<String?> currentAddress,
      Value<String?> occupation,
      Value<String?> company,
      Value<String?> phone,
      Value<String?> email,
      Value<String?> religion,
      Value<String?> tribe,
      required String maritalStatus,
      Value<String?> bloodGroup,
      Value<String?> genotype,
      Value<String?> biography,
      Value<String?> passport,
      Value<int?> fatherId,
      Value<int?> motherId,
      Value<int?> createdBy,
      required String status,
      Value<DateTime?> createdAt,
      Value<DateTime?> updatedAt,
      Value<DateTime?> lastSyncedAt,
    });
typedef $$PersonsTableUpdateCompanionBuilder =
    PersonsCompanion Function({
      Value<int> id,
      Value<String?> title,
      Value<String> firstName,
      Value<String?> middleName,
      Value<String> lastName,
      Value<String> gender,
      Value<String?> dateOfBirth,
      Value<String?> dateOfDeath,
      Value<String?> placeOfBirth,
      Value<String?> nationality,
      Value<String?> state,
      Value<String?> lga,
      Value<String?> village,
      Value<String?> homeAddress,
      Value<String?> currentAddress,
      Value<String?> occupation,
      Value<String?> company,
      Value<String?> phone,
      Value<String?> email,
      Value<String?> religion,
      Value<String?> tribe,
      Value<String> maritalStatus,
      Value<String?> bloodGroup,
      Value<String?> genotype,
      Value<String?> biography,
      Value<String?> passport,
      Value<int?> fatherId,
      Value<int?> motherId,
      Value<int?> createdBy,
      Value<String> status,
      Value<DateTime?> createdAt,
      Value<DateTime?> updatedAt,
      Value<DateTime?> lastSyncedAt,
    });

class $$PersonsTableFilterComposer
    extends Composer<_$AppDatabase, $PersonsTable> {
  $$PersonsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get firstName => $composableBuilder(
    column: $table.firstName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get middleName => $composableBuilder(
    column: $table.middleName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get lastName => $composableBuilder(
    column: $table.lastName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get gender => $composableBuilder(
    column: $table.gender,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get dateOfBirth => $composableBuilder(
    column: $table.dateOfBirth,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get dateOfDeath => $composableBuilder(
    column: $table.dateOfDeath,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get placeOfBirth => $composableBuilder(
    column: $table.placeOfBirth,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get nationality => $composableBuilder(
    column: $table.nationality,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get state => $composableBuilder(
    column: $table.state,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get lga => $composableBuilder(
    column: $table.lga,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get village => $composableBuilder(
    column: $table.village,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get homeAddress => $composableBuilder(
    column: $table.homeAddress,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get currentAddress => $composableBuilder(
    column: $table.currentAddress,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get occupation => $composableBuilder(
    column: $table.occupation,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get company => $composableBuilder(
    column: $table.company,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get phone => $composableBuilder(
    column: $table.phone,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get email => $composableBuilder(
    column: $table.email,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get religion => $composableBuilder(
    column: $table.religion,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get tribe => $composableBuilder(
    column: $table.tribe,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get maritalStatus => $composableBuilder(
    column: $table.maritalStatus,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get bloodGroup => $composableBuilder(
    column: $table.bloodGroup,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get genotype => $composableBuilder(
    column: $table.genotype,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get biography => $composableBuilder(
    column: $table.biography,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get passport => $composableBuilder(
    column: $table.passport,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get fatherId => $composableBuilder(
    column: $table.fatherId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get motherId => $composableBuilder(
    column: $table.motherId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get createdBy => $composableBuilder(
    column: $table.createdBy,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get lastSyncedAt => $composableBuilder(
    column: $table.lastSyncedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$PersonsTableOrderingComposer
    extends Composer<_$AppDatabase, $PersonsTable> {
  $$PersonsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get firstName => $composableBuilder(
    column: $table.firstName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get middleName => $composableBuilder(
    column: $table.middleName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get lastName => $composableBuilder(
    column: $table.lastName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get gender => $composableBuilder(
    column: $table.gender,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get dateOfBirth => $composableBuilder(
    column: $table.dateOfBirth,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get dateOfDeath => $composableBuilder(
    column: $table.dateOfDeath,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get placeOfBirth => $composableBuilder(
    column: $table.placeOfBirth,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get nationality => $composableBuilder(
    column: $table.nationality,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get state => $composableBuilder(
    column: $table.state,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get lga => $composableBuilder(
    column: $table.lga,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get village => $composableBuilder(
    column: $table.village,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get homeAddress => $composableBuilder(
    column: $table.homeAddress,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get currentAddress => $composableBuilder(
    column: $table.currentAddress,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get occupation => $composableBuilder(
    column: $table.occupation,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get company => $composableBuilder(
    column: $table.company,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get phone => $composableBuilder(
    column: $table.phone,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get email => $composableBuilder(
    column: $table.email,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get religion => $composableBuilder(
    column: $table.religion,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get tribe => $composableBuilder(
    column: $table.tribe,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get maritalStatus => $composableBuilder(
    column: $table.maritalStatus,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get bloodGroup => $composableBuilder(
    column: $table.bloodGroup,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get genotype => $composableBuilder(
    column: $table.genotype,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get biography => $composableBuilder(
    column: $table.biography,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get passport => $composableBuilder(
    column: $table.passport,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get fatherId => $composableBuilder(
    column: $table.fatherId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get motherId => $composableBuilder(
    column: $table.motherId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get createdBy => $composableBuilder(
    column: $table.createdBy,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get lastSyncedAt => $composableBuilder(
    column: $table.lastSyncedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$PersonsTableAnnotationComposer
    extends Composer<_$AppDatabase, $PersonsTable> {
  $$PersonsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<String> get firstName =>
      $composableBuilder(column: $table.firstName, builder: (column) => column);

  GeneratedColumn<String> get middleName => $composableBuilder(
    column: $table.middleName,
    builder: (column) => column,
  );

  GeneratedColumn<String> get lastName =>
      $composableBuilder(column: $table.lastName, builder: (column) => column);

  GeneratedColumn<String> get gender =>
      $composableBuilder(column: $table.gender, builder: (column) => column);

  GeneratedColumn<String> get dateOfBirth => $composableBuilder(
    column: $table.dateOfBirth,
    builder: (column) => column,
  );

  GeneratedColumn<String> get dateOfDeath => $composableBuilder(
    column: $table.dateOfDeath,
    builder: (column) => column,
  );

  GeneratedColumn<String> get placeOfBirth => $composableBuilder(
    column: $table.placeOfBirth,
    builder: (column) => column,
  );

  GeneratedColumn<String> get nationality => $composableBuilder(
    column: $table.nationality,
    builder: (column) => column,
  );

  GeneratedColumn<String> get state =>
      $composableBuilder(column: $table.state, builder: (column) => column);

  GeneratedColumn<String> get lga =>
      $composableBuilder(column: $table.lga, builder: (column) => column);

  GeneratedColumn<String> get village =>
      $composableBuilder(column: $table.village, builder: (column) => column);

  GeneratedColumn<String> get homeAddress => $composableBuilder(
    column: $table.homeAddress,
    builder: (column) => column,
  );

  GeneratedColumn<String> get currentAddress => $composableBuilder(
    column: $table.currentAddress,
    builder: (column) => column,
  );

  GeneratedColumn<String> get occupation => $composableBuilder(
    column: $table.occupation,
    builder: (column) => column,
  );

  GeneratedColumn<String> get company =>
      $composableBuilder(column: $table.company, builder: (column) => column);

  GeneratedColumn<String> get phone =>
      $composableBuilder(column: $table.phone, builder: (column) => column);

  GeneratedColumn<String> get email =>
      $composableBuilder(column: $table.email, builder: (column) => column);

  GeneratedColumn<String> get religion =>
      $composableBuilder(column: $table.religion, builder: (column) => column);

  GeneratedColumn<String> get tribe =>
      $composableBuilder(column: $table.tribe, builder: (column) => column);

  GeneratedColumn<String> get maritalStatus => $composableBuilder(
    column: $table.maritalStatus,
    builder: (column) => column,
  );

  GeneratedColumn<String> get bloodGroup => $composableBuilder(
    column: $table.bloodGroup,
    builder: (column) => column,
  );

  GeneratedColumn<String> get genotype =>
      $composableBuilder(column: $table.genotype, builder: (column) => column);

  GeneratedColumn<String> get biography =>
      $composableBuilder(column: $table.biography, builder: (column) => column);

  GeneratedColumn<String> get passport =>
      $composableBuilder(column: $table.passport, builder: (column) => column);

  GeneratedColumn<int> get fatherId =>
      $composableBuilder(column: $table.fatherId, builder: (column) => column);

  GeneratedColumn<int> get motherId =>
      $composableBuilder(column: $table.motherId, builder: (column) => column);

  GeneratedColumn<int> get createdBy =>
      $composableBuilder(column: $table.createdBy, builder: (column) => column);

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get lastSyncedAt => $composableBuilder(
    column: $table.lastSyncedAt,
    builder: (column) => column,
  );
}

class $$PersonsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $PersonsTable,
          PersonData,
          $$PersonsTableFilterComposer,
          $$PersonsTableOrderingComposer,
          $$PersonsTableAnnotationComposer,
          $$PersonsTableCreateCompanionBuilder,
          $$PersonsTableUpdateCompanionBuilder,
          (
            PersonData,
            BaseReferences<_$AppDatabase, $PersonsTable, PersonData>,
          ),
          PersonData,
          PrefetchHooks Function()
        > {
  $$PersonsTableTableManager(_$AppDatabase db, $PersonsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PersonsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PersonsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PersonsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String?> title = const Value.absent(),
                Value<String> firstName = const Value.absent(),
                Value<String?> middleName = const Value.absent(),
                Value<String> lastName = const Value.absent(),
                Value<String> gender = const Value.absent(),
                Value<String?> dateOfBirth = const Value.absent(),
                Value<String?> dateOfDeath = const Value.absent(),
                Value<String?> placeOfBirth = const Value.absent(),
                Value<String?> nationality = const Value.absent(),
                Value<String?> state = const Value.absent(),
                Value<String?> lga = const Value.absent(),
                Value<String?> village = const Value.absent(),
                Value<String?> homeAddress = const Value.absent(),
                Value<String?> currentAddress = const Value.absent(),
                Value<String?> occupation = const Value.absent(),
                Value<String?> company = const Value.absent(),
                Value<String?> phone = const Value.absent(),
                Value<String?> email = const Value.absent(),
                Value<String?> religion = const Value.absent(),
                Value<String?> tribe = const Value.absent(),
                Value<String> maritalStatus = const Value.absent(),
                Value<String?> bloodGroup = const Value.absent(),
                Value<String?> genotype = const Value.absent(),
                Value<String?> biography = const Value.absent(),
                Value<String?> passport = const Value.absent(),
                Value<int?> fatherId = const Value.absent(),
                Value<int?> motherId = const Value.absent(),
                Value<int?> createdBy = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<DateTime?> createdAt = const Value.absent(),
                Value<DateTime?> updatedAt = const Value.absent(),
                Value<DateTime?> lastSyncedAt = const Value.absent(),
              }) => PersonsCompanion(
                id: id,
                title: title,
                firstName: firstName,
                middleName: middleName,
                lastName: lastName,
                gender: gender,
                dateOfBirth: dateOfBirth,
                dateOfDeath: dateOfDeath,
                placeOfBirth: placeOfBirth,
                nationality: nationality,
                state: state,
                lga: lga,
                village: village,
                homeAddress: homeAddress,
                currentAddress: currentAddress,
                occupation: occupation,
                company: company,
                phone: phone,
                email: email,
                religion: religion,
                tribe: tribe,
                maritalStatus: maritalStatus,
                bloodGroup: bloodGroup,
                genotype: genotype,
                biography: biography,
                passport: passport,
                fatherId: fatherId,
                motherId: motherId,
                createdBy: createdBy,
                status: status,
                createdAt: createdAt,
                updatedAt: updatedAt,
                lastSyncedAt: lastSyncedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String?> title = const Value.absent(),
                required String firstName,
                Value<String?> middleName = const Value.absent(),
                required String lastName,
                required String gender,
                Value<String?> dateOfBirth = const Value.absent(),
                Value<String?> dateOfDeath = const Value.absent(),
                Value<String?> placeOfBirth = const Value.absent(),
                Value<String?> nationality = const Value.absent(),
                Value<String?> state = const Value.absent(),
                Value<String?> lga = const Value.absent(),
                Value<String?> village = const Value.absent(),
                Value<String?> homeAddress = const Value.absent(),
                Value<String?> currentAddress = const Value.absent(),
                Value<String?> occupation = const Value.absent(),
                Value<String?> company = const Value.absent(),
                Value<String?> phone = const Value.absent(),
                Value<String?> email = const Value.absent(),
                Value<String?> religion = const Value.absent(),
                Value<String?> tribe = const Value.absent(),
                required String maritalStatus,
                Value<String?> bloodGroup = const Value.absent(),
                Value<String?> genotype = const Value.absent(),
                Value<String?> biography = const Value.absent(),
                Value<String?> passport = const Value.absent(),
                Value<int?> fatherId = const Value.absent(),
                Value<int?> motherId = const Value.absent(),
                Value<int?> createdBy = const Value.absent(),
                required String status,
                Value<DateTime?> createdAt = const Value.absent(),
                Value<DateTime?> updatedAt = const Value.absent(),
                Value<DateTime?> lastSyncedAt = const Value.absent(),
              }) => PersonsCompanion.insert(
                id: id,
                title: title,
                firstName: firstName,
                middleName: middleName,
                lastName: lastName,
                gender: gender,
                dateOfBirth: dateOfBirth,
                dateOfDeath: dateOfDeath,
                placeOfBirth: placeOfBirth,
                nationality: nationality,
                state: state,
                lga: lga,
                village: village,
                homeAddress: homeAddress,
                currentAddress: currentAddress,
                occupation: occupation,
                company: company,
                phone: phone,
                email: email,
                religion: religion,
                tribe: tribe,
                maritalStatus: maritalStatus,
                bloodGroup: bloodGroup,
                genotype: genotype,
                biography: biography,
                passport: passport,
                fatherId: fatherId,
                motherId: motherId,
                createdBy: createdBy,
                status: status,
                createdAt: createdAt,
                updatedAt: updatedAt,
                lastSyncedAt: lastSyncedAt,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$PersonsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $PersonsTable,
      PersonData,
      $$PersonsTableFilterComposer,
      $$PersonsTableOrderingComposer,
      $$PersonsTableAnnotationComposer,
      $$PersonsTableCreateCompanionBuilder,
      $$PersonsTableUpdateCompanionBuilder,
      (PersonData, BaseReferences<_$AppDatabase, $PersonsTable, PersonData>),
      PersonData,
      PrefetchHooks Function()
    >;
typedef $$LocalProfilesTableCreateCompanionBuilder =
    LocalProfilesCompanion Function({
      Value<int> id,
      required int personId,
      Value<String?> token,
      Value<DateTime?> updatedAt,
    });
typedef $$LocalProfilesTableUpdateCompanionBuilder =
    LocalProfilesCompanion Function({
      Value<int> id,
      Value<int> personId,
      Value<String?> token,
      Value<DateTime?> updatedAt,
    });

class $$LocalProfilesTableFilterComposer
    extends Composer<_$AppDatabase, $LocalProfilesTable> {
  $$LocalProfilesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get personId => $composableBuilder(
    column: $table.personId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get token => $composableBuilder(
    column: $table.token,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$LocalProfilesTableOrderingComposer
    extends Composer<_$AppDatabase, $LocalProfilesTable> {
  $$LocalProfilesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get personId => $composableBuilder(
    column: $table.personId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get token => $composableBuilder(
    column: $table.token,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$LocalProfilesTableAnnotationComposer
    extends Composer<_$AppDatabase, $LocalProfilesTable> {
  $$LocalProfilesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get personId =>
      $composableBuilder(column: $table.personId, builder: (column) => column);

  GeneratedColumn<String> get token =>
      $composableBuilder(column: $table.token, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$LocalProfilesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $LocalProfilesTable,
          LocalProfileData,
          $$LocalProfilesTableFilterComposer,
          $$LocalProfilesTableOrderingComposer,
          $$LocalProfilesTableAnnotationComposer,
          $$LocalProfilesTableCreateCompanionBuilder,
          $$LocalProfilesTableUpdateCompanionBuilder,
          (
            LocalProfileData,
            BaseReferences<
              _$AppDatabase,
              $LocalProfilesTable,
              LocalProfileData
            >,
          ),
          LocalProfileData,
          PrefetchHooks Function()
        > {
  $$LocalProfilesTableTableManager(_$AppDatabase db, $LocalProfilesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$LocalProfilesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$LocalProfilesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$LocalProfilesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> personId = const Value.absent(),
                Value<String?> token = const Value.absent(),
                Value<DateTime?> updatedAt = const Value.absent(),
              }) => LocalProfilesCompanion(
                id: id,
                personId: personId,
                token: token,
                updatedAt: updatedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int personId,
                Value<String?> token = const Value.absent(),
                Value<DateTime?> updatedAt = const Value.absent(),
              }) => LocalProfilesCompanion.insert(
                id: id,
                personId: personId,
                token: token,
                updatedAt: updatedAt,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$LocalProfilesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $LocalProfilesTable,
      LocalProfileData,
      $$LocalProfilesTableFilterComposer,
      $$LocalProfilesTableOrderingComposer,
      $$LocalProfilesTableAnnotationComposer,
      $$LocalProfilesTableCreateCompanionBuilder,
      $$LocalProfilesTableUpdateCompanionBuilder,
      (
        LocalProfileData,
        BaseReferences<_$AppDatabase, $LocalProfilesTable, LocalProfileData>,
      ),
      LocalProfileData,
      PrefetchHooks Function()
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$EventsTableTableManager get events =>
      $$EventsTableTableManager(_db, _db.events);
  $$GalleriesTableTableManager get galleries =>
      $$GalleriesTableTableManager(_db, _db.galleries);
  $$DocumentariesTableTableManager get documentaries =>
      $$DocumentariesTableTableManager(_db, _db.documentaries);
  $$PersonsTableTableManager get persons =>
      $$PersonsTableTableManager(_db, _db.persons);
  $$LocalProfilesTableTableManager get localProfiles =>
      $$LocalProfilesTableTableManager(_db, _db.localProfiles);
}
