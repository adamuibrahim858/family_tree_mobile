import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';
import 'package:family_tree_mobile/core/config/app_config.dart';
import 'package:family_tree_mobile/core/data/prototype_data.dart';
import 'package:family_tree_mobile/features/events/models/event.dart';
import 'package:family_tree_mobile/features/galleries/models/gallery.dart';
import 'package:family_tree_mobile/features/documentaries/models/documentary.dart';
import 'package:family_tree_mobile/features/persons/models/person.dart';

import 'event_table.dart';
import 'gallery_table.dart';
import 'documentary_table.dart';
import 'person_table.dart';

part 'database.g.dart';

@DriftDatabase(
  tables: [Events, Galleries, Documentaries, Persons, LocalProfiles],
)
class AppDatabase extends _$AppDatabase {
  final bool _autoSeedPrototype;
  Future<void>? _seedFuture;

  AppDatabase([QueryExecutor? e, bool? autoSeedPrototype])
      : _autoSeedPrototype = autoSeedPrototype ?? (e == null),
        super(e ?? _openConnection());

  static AppDatabase? _instance;

  static AppDatabase get instance {
    _instance ??= AppDatabase();
    return _instance!;
  }

  /// Ensures static prototype data is populated once in debug/demo mode only.
  /// Production release builds skip prototype seeding automatically.
  Future<void> ensureSeeded() {
    if (!_autoSeedPrototype || !AppConfig.enableDemoData) {
      return Future.value();
    }
    return _seedFuture ??= PrototypeData.seedIfEmpty(this);
  }

  @override
  int get schemaVersion => 5;

  @override
  MigrationStrategy get migration {
    return MigrationStrategy(
      onCreate: (Migrator m) async {
        await m.createAll();
      },
      onUpgrade: (Migrator m, int from, int to) async {
        if (from < 2) {
          // Version 2: add the galleries table
          await m.createTable(galleries);
        }
        if (from < 3) {
          // Version 3: add the documentaries table
          await m.createTable(documentaries);
        }
        if (from < 4) {
          // Version 4: add the persons and local_profiles tables
          await m.createTable(persons);
          await m.createTable(localProfiles);
        }
        if (from < 5) {
          // Version 5: align documentaries with Laravel DocumentaryResource
          await m.addColumn(documentaries, documentaries.document);
          await m.addColumn(documentaries, documentaries.publishedDate);
        }
      },
    );
  }

  static QueryExecutor _openConnection() {
    return driftDatabase(
      name: 'salman_family_events',
      web: DriftWebOptions(
        sqlite3Wasm: Uri.parse('sqlite3.wasm'),
        driftWorker: Uri.parse('drift_worker.js'),
      ),
    );
  }

  // ─── Events ────────────────────────────────────────────────────────────────

  Future<List<EventData>> getAllEventRows() {
    return (select(events)..orderBy([
          (t) => OrderingTerm(expression: t.startsAt, mode: OrderingMode.asc),
        ]))
        .get();
  }

  Future<DateTime?> getLastSyncedTime() async {
    final query = select(events)
      ..orderBy([
        (t) =>
            OrderingTerm(expression: t.lastSyncedAt, mode: OrderingMode.desc),
      ]);
    query.limit(1);
    final row = await query.getSingleOrNull();
    return row?.lastSyncedAt;
  }

  Future<void> saveEvents(List<Event> newEvents, DateTime syncTime) async {
    await batch((batch) {
      for (final event in newEvents) {
        batch.insert(
          events,
          EventsCompanion(
            id: Value(event.id),
            title: Value(event.title),
            type: Value(event.type),
            description: Value(event.description),
            startsAt: Value(event.startsAt),
            endsAt: Value(event.endsAt),
            location: Value(event.location),
            status: Value(event.status),
            createdBy: Value(event.createdBy),
            creatorId: Value(event.creator?.id),
            creatorName: Value(event.creator?.name),
            creatorEmail: Value(event.creator?.email),
            attendingCount: Value(event.rsvpSummary?.attending ?? 0),
            maybeCount: Value(event.rsvpSummary?.maybe ?? 0),
            declinedCount: Value(event.rsvpSummary?.declined ?? 0),
            totalRsvp: Value(event.rsvpSummary?.total ?? 0),
            userRsvpStatus: Value(event.userRsvpStatus),
            createdAt: Value(event.createdAt),
            updatedAt: Value(event.updatedAt),
            lastSyncedAt: Value(syncTime),
          ),
          mode: InsertMode.insertOrReplace,
        );
      }
    });
  }

  Future<void> removeStaleEvents(List<int> currentApiIds) async {
    if (currentApiIds.isEmpty) {
      await delete(events).go();
    } else {
      await (delete(events)..where((t) => t.id.isNotIn(currentApiIds))).go();
    }
  }

  Future<void> clearAllEvents() async {
    await delete(events).go();
  }

  // ─── Galleries ─────────────────────────────────────────────────────────────

  Future<List<GalleryData>> getAllGalleryRows() {
    return (select(galleries)..orderBy([
          (t) => OrderingTerm(expression: t.id, mode: OrderingMode.desc),
        ]))
        .get();
  }

  Future<DateTime?> getLastSyncedTimeForGalleries() async {
    final query = select(galleries)
      ..orderBy([
        (t) =>
            OrderingTerm(expression: t.lastSyncedAt, mode: OrderingMode.desc),
      ]);
    query.limit(1);
    final row = await query.getSingleOrNull();
    return row?.lastSyncedAt;
  }

  Future<void> saveGalleries(
    List<Gallery> newGalleries,
    DateTime syncTime,
  ) async {
    await batch((batch) {
      for (final gallery in newGalleries) {
        batch.insert(
          galleries,
          GalleriesCompanion(
            id: Value(gallery.id),
            personId: Value(gallery.personId),
            title: Value(gallery.title),
            description: Value(gallery.description),
            coverPhoto: Value(gallery.coverPhoto),
            photos: Value(gallery.photos),
            createdAt: Value(gallery.createdAt),
            updatedAt: Value(gallery.updatedAt),
            lastSyncedAt: Value(syncTime),
          ),
          mode: InsertMode.insertOrReplace,
        );
      }
    });
  }

  Future<void> removeStaleGalleries(List<int> currentApiIds) async {
    if (currentApiIds.isEmpty) {
      await delete(galleries).go();
    } else {
      await (delete(galleries)..where((t) => t.id.isNotIn(currentApiIds))).go();
    }
  }

  Future<void> clearAllGalleries() async {
    await delete(galleries).go();
  }

  // ─── Documentaries ─────────────────────────────────────────────────────────

  Future<List<DocumentaryData>> getAllDocumentaryRows() {
    return (select(documentaries)..orderBy([
          (t) => OrderingTerm(expression: t.id, mode: OrderingMode.desc),
        ]))
        .get();
  }

  Future<DocumentaryData?> getDocumentaryRowById(int id) {
    return (select(
      documentaries,
    )..where((t) => t.id.equals(id))).getSingleOrNull();
  }

  Future<DateTime?> getLastSyncedTimeForDocumentaries() async {
    final query = select(documentaries)
      ..orderBy([
        (t) =>
            OrderingTerm(expression: t.lastSyncedAt, mode: OrderingMode.desc),
      ]);
    query.limit(1);
    final row = await query.getSingleOrNull();
    return row?.lastSyncedAt;
  }

  Future<void> saveDocumentaries(
    List<Documentary> docs,
    DateTime syncTime,
  ) async {
    await batch((batch) {
      for (final doc in docs) {
        batch.insert(
          documentaries,
          _documentaryToCompanion(doc, syncTime),
          mode: InsertMode.insertOrReplace,
        );
      }
    });
  }

  Future<void> saveDocumentary(Documentary doc, DateTime syncTime) async {
    await into(
      documentaries,
    ).insertOnConflictUpdate(_documentaryToCompanion(doc, syncTime));
  }

  Future<void> removeStaleDocumentaries(List<int> currentApiIds) async {
    if (currentApiIds.isEmpty) {
      await delete(documentaries).go();
    } else {
      await (delete(
        documentaries,
      )..where((t) => t.id.isNotIn(currentApiIds))).go();
    }
  }

  Future<void> deleteDocumentaryById(int id) async {
    await (delete(documentaries)..where((t) => t.id.equals(id))).go();
  }

  Future<void> clearAllDocumentaries() async {
    await delete(documentaries).go();
  }

  DocumentariesCompanion _documentaryToCompanion(
    Documentary doc,
    DateTime syncTime,
  ) {
    return DocumentariesCompanion(
      id: Value(doc.id),
      personId: Value(doc.personId),
      title: Value(doc.title),
      content: Value(doc.content),
      photos: Value(doc.photos),
      videoUrl: Value(doc.videoUrl),
      document: Value(doc.document),
      publishedDate: Value(doc.publishedDate),
      status: Value(doc.status),
      createdAt: Value(doc.createdAt),
      updatedAt: Value(doc.updatedAt),
      lastSyncedAt: Value(syncTime),
    );
  }

  // ─── Persons ───────────────────────────────────────────────────────────────

  Future<List<PersonData>> getAllPersonRows() {
    return (select(persons)..orderBy([
          (t) => OrderingTerm(expression: t.lastName, mode: OrderingMode.asc),
        ]))
        .get();
  }

  Future<PersonData?> getPersonRowById(int id) {
    return (select(persons)..where((t) => t.id.equals(id))).getSingleOrNull();
  }

  Future<DateTime?> getLastSyncedTimeForPersons() async {
    final query = select(persons)
      ..orderBy([
        (t) =>
            OrderingTerm(expression: t.lastSyncedAt, mode: OrderingMode.desc),
      ]);
    query.limit(1);
    final row = await query.getSingleOrNull();
    return row?.lastSyncedAt;
  }

  Future<void> savePersons(List<Person> personList, DateTime syncTime) async {
    await batch((batch) {
      for (final p in personList) {
        batch.insert(
          persons,
          _personToCompanion(p, syncTime),
          mode: InsertMode.insertOrReplace,
        );
      }
    });
  }

  Future<void> savePerson(Person p, DateTime syncTime) async {
    await into(persons).insertOnConflictUpdate(_personToCompanion(p, syncTime));
  }

  Future<void> removeStalePersons(List<int> currentApiIds) async {
    if (currentApiIds.isEmpty) {
      await delete(persons).go();
    } else {
      await (delete(persons)..where((t) => t.id.isNotIn(currentApiIds))).go();
    }
  }

  Future<void> deletePersonById(int id) async {
    await (delete(persons)..where((t) => t.id.equals(id))).go();
  }

  Future<void> clearAllPersons() async {
    await delete(persons).go();
  }

  PersonsCompanion _personToCompanion(Person p, DateTime syncTime) {
    return PersonsCompanion(
      id: Value(p.id),
      title: Value(p.title),
      firstName: Value(p.firstName),
      middleName: Value(p.middleName),
      lastName: Value(p.lastName),
      gender: Value(p.gender),
      dateOfBirth: Value(p.dateOfBirth),
      dateOfDeath: Value(p.dateOfDeath),
      placeOfBirth: Value(p.placeOfBirth),
      nationality: Value(p.nationality),
      state: Value(p.state),
      lga: Value(p.lga),
      village: Value(p.village),
      homeAddress: Value(p.homeAddress),
      currentAddress: Value(p.currentAddress),
      occupation: Value(p.occupation),
      company: Value(p.company),
      phone: Value(p.phone),
      email: Value(p.email),
      religion: Value(p.religion),
      tribe: Value(p.tribe),
      maritalStatus: Value(p.maritalStatus),
      bloodGroup: Value(p.bloodGroup),
      genotype: Value(p.genotype),
      biography: Value(p.biography),
      passport: Value(p.passport),
      fatherId: Value(p.fatherId),
      motherId: Value(p.motherId),
      createdBy: Value(p.createdBy),
      status: Value(p.status),
      createdAt: Value(p.createdAt),
      updatedAt: Value(p.updatedAt),
      lastSyncedAt: Value(syncTime),
    );
  }

  // ─── Local Profile ─────────────────────────────────────────────────────────

  Future<void> setLocalProfile(int personId, {String? token}) async {
    await delete(localProfiles).go();
    await into(localProfiles).insert(
      LocalProfilesCompanion(
        personId: Value(personId),
        token: Value(token),
        updatedAt: Value(DateTime.now()),
      ),
    );
  }

  Future<LocalProfileData?> getLocalProfileRow() async {
    final rows = await (select(localProfiles)..limit(1)).get();
    return rows.isNotEmpty ? rows.first : null;
  }

  Future<void> clearLocalProfile() async {
    await delete(localProfiles).go();
  }
}

// ─── Model converters ──────────────────────────────────────────────────────

Gallery galleryDataToGallery(GalleryData data) {
  return Gallery(
    id: data.id,
    personId: data.personId,
    title: data.title,
    description: data.description,
    photos: data.photos,
    coverPhoto: data.coverPhoto,
    createdAt: data.createdAt,
    updatedAt: data.updatedAt,
  );
}

Documentary documentaryDataToDocumentary(DocumentaryData data) {
  return Documentary(
    id: data.id,
    personId: data.personId,
    title: data.title,
    content: data.content,
    photos: data.photos,
    videoUrl: data.videoUrl,
    document: data.document,
    publishedDate: data.publishedDate,
    status: data.status,
    createdAt: data.createdAt,
    updatedAt: data.updatedAt,
  );
}

Event eventDataToEvent(EventData data) {
  return Event(
    id: data.id,
    title: data.title,
    type: data.type,
    description: data.description,
    startsAt: data.startsAt,
    endsAt: data.endsAt,
    location: data.location,
    status: data.status,
    createdBy: data.createdBy,
    creator:
        (data.creatorId != null ||
            data.creatorName != null ||
            data.creatorEmail != null)
        ? EventCreator(
            id: data.creatorId ?? 0,
            name: data.creatorName ?? '',
            email: data.creatorEmail ?? '',
          )
        : null,
    rsvpSummary: RsvpSummary(
      attending: data.attendingCount,
      maybe: data.maybeCount,
      declined: data.declinedCount,
      total: data.totalRsvp,
    ),
    userRsvpStatus: data.userRsvpStatus,
    createdAt: data.createdAt,
    updatedAt: data.updatedAt,
  );
}

Person personDataToPerson(PersonData data) {
  return Person(
    id: data.id,
    title: data.title,
    firstName: data.firstName,
    middleName: data.middleName,
    lastName: data.lastName,
    gender: data.gender,
    dateOfBirth: data.dateOfBirth,
    dateOfDeath: data.dateOfDeath,
    placeOfBirth: data.placeOfBirth,
    nationality: data.nationality,
    state: data.state,
    lga: data.lga,
    village: data.village,
    homeAddress: data.homeAddress,
    currentAddress: data.currentAddress,
    occupation: data.occupation,
    company: data.company,
    phone: data.phone,
    email: data.email,
    religion: data.religion,
    tribe: data.tribe,
    maritalStatus: data.maritalStatus,
    bloodGroup: data.bloodGroup,
    genotype: data.genotype,
    biography: data.biography,
    passport: data.passport,
    fatherId: data.fatherId,
    motherId: data.motherId,
    createdBy: data.createdBy,
    status: data.status,
    createdAt: data.createdAt,
    updatedAt: data.updatedAt,
  );
}
