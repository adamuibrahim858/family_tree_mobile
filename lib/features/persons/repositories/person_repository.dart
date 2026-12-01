import 'package:family_tree_mobile/core/data/prototype_data.dart';
import 'package:family_tree_mobile/core/database/database.dart';
import 'package:family_tree_mobile/features/persons/models/person.dart';

class PersonConflictException implements Exception {
  final String message;

  const PersonConflictException(this.message);

  @override
  String toString() => message;
}

class ProfileSaveResult {
  final Person person;
  final bool wasExistingDuplicate;
  final String? message;

  const ProfileSaveResult({
    required this.person,
    required this.wasExistingDuplicate,
    this.message,
  });
}

class PersonRepository {
  final AppDatabase _db;

  PersonRepository({AppDatabase? database}) : _db = database ?? AppDatabase.instance;

  Future<void> _prepare() => _db.ensureSeeded();

  // ─── Local Profile Access ──────────────────────────────────────────────────

  /// Returns the locally stored active user profile, or null if none exists.
  Future<Person?> getLocalProfile() async {
    await _prepare();
    final profileRow = await _db.getLocalProfileRow();
    if (profileRow == null) return null;

    final personRow = await _db.getPersonRowById(profileRow.personId);
    if (personRow == null) return null;

    return personDataToPerson(personRow);
  }

  /// True if a local profile has been configured.
  Future<bool> hasLocalProfile() async {
    await _prepare();
    final row = await _db.getLocalProfileRow();
    return row != null;
  }

  /// Clears the local profile selection.
  Future<void> clearLocalProfile() async {
    await _prepare();
    await _db.clearLocalProfile();
  }

  // ─── Duplicate Detection & Normalization ───────────────────────────────────

  /// Normalizes a phone string by removing non-digits (preserving leading +).
  static String normalizePhone(String raw) {
    return raw.replaceAll(RegExp(r'[\s\-\(\)\.]'), '').trim();
  }

  /// Extracts the most significant digits for phone comparison (e.g. last 10 digits).
  static String phoneSignificantDigits(String phone) {
    final digits = phone.replaceAll(RegExp(r'\D'), '');
    if (digits.length > 10) {
      return digits.substring(digits.length - 10);
    }
    return digits;
  }

  /// Compares two phone numbers accounting for standard formatting differences
  /// such as 08012345678, 080 1234 5678, and +2348012345678.
  static bool isPhoneMatch(String? phoneA, String? phoneB) {
    if (phoneA == null || phoneB == null) return false;
    final a = normalizePhone(phoneA);
    final b = normalizePhone(phoneB);
    if (a.isEmpty || b.isEmpty) return false;
    if (a == b) return true;

    final sigA = phoneSignificantDigits(a);
    final sigB = phoneSignificantDigits(b);
    return sigA.isNotEmpty && sigA == sigB;
  }

  /// Compares two email addresses without case sensitivity.
  static bool isEmailMatch(String? emailA, String? emailB) {
    if (emailA == null || emailB == null) return false;
    final a = emailA.trim().toLowerCase();
    final b = emailB.trim().toLowerCase();
    return a.isNotEmpty && a == b;
  }

  /// Checks local SQLite records to detect whether a person with the given
  /// phone or email already exists.
  Future<Person?> findDuplicateLocally({String? phone, String? email}) async {
    await _prepare();
    final rows = await _db.getAllPersonRows();
    final allPersons = rows.map(personDataToPerson).toList();

    if (phone != null && phone.trim().isNotEmpty) {
      for (final p in allPersons) {
        if (isPhoneMatch(p.phone, phone)) {
          return p;
        }
      }
    }

    if (email != null && email.trim().isNotEmpty) {
      for (final p in allPersons) {
        if (isEmailMatch(p.email, email)) {
          return p;
        }
      }
    }

    return null;
  }

  Future<int> _nextPersonId() async {
    final rows = await _db.getAllPersonRows();
    if (rows.isEmpty) return 1;
    final maxId = rows.map((r) => r.id).reduce((a, b) => a > b ? a : b);
    return maxId + 1;
  }

  Person _personFromMap(int id, Map<String, dynamic> data, {DateTime? createdAt}) {
    final now = DateTime.now();
    return Person.fromJson({
      ...data,
      'id': id,
      'created_at': (createdAt ?? now).toIso8601String(),
      'updated_at': now.toIso8601String(),
    });
  }

  // ─── First-Time Profile & Member Creation (Offline Prototype) ──────────────

  /// Handles first-time user profile setup locally:
  /// 1. Checks local records for an existing match by phone or email.
  /// 2. If found, binds that existing person as the active local profile.
  /// 3. Otherwise creates a new local person and sets it as the active profile.
  Future<ProfileSaveResult> saveInitialProfile(Map<String, dynamic> data) async {
    await _prepare();
    final phone = data['phone'] as String?;
    final email = data['email'] as String?;

    final duplicate = await findDuplicateLocally(phone: phone, email: email);
    if (duplicate != null) {
      await _db.savePerson(duplicate, DateTime.now());
      await _db.setLocalProfile(duplicate.id);

      return ProfileSaveResult(
        person: duplicate,
        wasExistingDuplicate: true,
        message: 'An existing profile was found using your contact information. '
            'We have loaded your family profile.',
      );
    }

    final id = await _nextPersonId();
    final created = _personFromMap(id, data);
    await _db.savePerson(created, DateTime.now());
    await _db.setLocalProfile(created.id);

    return ProfileSaveResult(
      person: created,
      wasExistingDuplicate: false,
      message: 'Profile created successfully.',
    );
  }

  /// Adds a new family member locally without replacing the active user profile.
  Future<Person> createPerson(Map<String, dynamic> data) async {
    await _prepare();
    final phone = data['phone'] as String?;
    final email = data['email'] as String?;

    final duplicate = await findDuplicateLocally(phone: phone, email: email);
    if (duplicate != null) {
      throw PersonConflictException(
        'A family member with this phone or email already exists (${duplicate.fullName}).',
      );
    }

    final id = await _nextPersonId();
    final created = _personFromMap(id, data);
    await _db.savePerson(created, DateTime.now());
    return created;
  }

  /// Updates an existing profile locally, preventing duplicate phone/email conflicts.
  Future<Person> updateProfile(
    int currentProfileId,
    Map<String, dynamic> data,
  ) async {
    await _prepare();
    final phone = data['phone'] as String?;
    final email = data['email'] as String?;

    final duplicate = await findDuplicateLocally(phone: phone, email: email);
    if (duplicate != null && duplicate.id != currentProfileId) {
      throw PersonConflictException(
        'The phone number or email entered belongs to another registered family member (${duplicate.fullName}).',
      );
    }

    final existing = await getCachedPersonById(currentProfileId);
    final updated = _personFromMap(
      currentProfileId,
      data,
      createdAt: existing?.createdAt,
    );

    await _db.savePerson(updated, DateTime.now());
    await _db.setLocalProfile(updated.id);
    return updated;
  }

  /// Refreshes the active local profile from local storage.
  Future<Person?> syncLocalProfile() async {
    await _prepare();
    return getLocalProfile();
  }

  // ─── Family Directory / Local Persons ──────────────────────────────────────

  /// Reads all family members directly from local SQLite.
  Future<List<Person>> getCachedPersons() async {
    await _prepare();
    final rows = await _db.getAllPersonRows();
    return rows.map(personDataToPerson).toList();
  }

  /// Reads a single person from local SQLite.
  Future<Person?> getCachedPersonById(int id) async {
    await _prepare();
    final row = await _db.getPersonRowById(id);
    return row != null ? personDataToPerson(row) : null;
  }

  /// Reloads prototype data into local SQLite if missing and returns all members.
  Future<List<Person>> syncPersons() async {
    await _prepare();
    final existing = await _db.getAllPersonRows();
    if (existing.isEmpty) {
      await _db.savePersons(PrototypeData.persons, DateTime.now());
    }
    return getCachedPersons();
  }

  /// Returns the timestamp of the last local data update.
  Future<DateTime?> getLastSyncedAt() async {
    await _prepare();
    return _db.getLastSyncedTimeForPersons();
  }
}
