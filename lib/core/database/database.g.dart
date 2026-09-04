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

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $EventsTable events = $EventsTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [events];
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

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$EventsTableTableManager get events =>
      $$EventsTableTableManager(_db, _db.events);
}
