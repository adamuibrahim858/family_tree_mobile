import 'package:family_tree_mobile/core/database/database.dart';
import 'package:family_tree_mobile/features/persons/models/person.dart';
import 'package:family_tree_mobile/features/persons/services/person_api_service.dart';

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
  final PersonApiService _apiService;
  final AppDatabase _db;

  PersonRepository({
    PersonApiService? apiService,
    AppDatabase? database,
  })  : _apiService = apiService ?? PersonApiService(),
        _db = database ?? AppDatabase.instance;

  // ─── Local Profile Access ──────────────────────────────────────────────────

  /// Returns the locally stored active user profile, or null if none exists.
  Future<Person?> getLocalProfile() async {
    final profileRow = await _db.getLocalProfileRow();
    if (profileRow == null) return null;

    final personRow = await _db.getPersonRowById(profileRow.personId);
    if (personRow == null) return null;

    return personDataToPerson(personRow);
  }

  /// True if a local profile has been configured.
  Future<bool> hasLocalProfile() async {
    final row = await _db.getLocalProfileRow();
    return row != null;
  }

  /// Returns any saved Bearer token for the local user.
  Future<String?> getLocalProfileToken() async {
    final row = await _db.getLocalProfileRow();
    return row?.token;
  }

  /// Clears the local profile selection.
  Future<void> clearLocalProfile() async {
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

  /// Checks the remote API using the documented `search` filter to detect
  /// whether a person with the given phone or email already exists.
  Future<Person?> findDuplicateOnApi({String? phone, String? email}) async {
    // 1. Check Phone match
    if (phone != null && phone.trim().isNotEmpty) {
      final normalized = normalizePhone(phone);
      final sigDigits = phoneSignificantDigits(normalized);
      // Query API search with significant phone digits or normalized phone
      final results = await _apiService.fetchPersons(
        search: sigDigits.isNotEmpty ? sigDigits : normalized,
        perPage: 25,
      );

      for (final p in results) {
        if (isPhoneMatch(p.phone, phone)) {
          return p;
        }
      }
    }

    // 2. Check Email match
    if (email != null && email.trim().isNotEmpty) {
      final cleanEmail = email.trim().toLowerCase();
      final results = await _apiService.fetchPersons(
        search: cleanEmail,
        perPage: 25,
      );

      for (final p in results) {
        if (isEmailMatch(p.email, cleanEmail)) {
          return p;
        }
      }
    }

    return null;
  }

  // ─── First-Time Profile Creation Flow ──────────────────────────────────────

  /// Handles first-time user profile registration:
  /// 1. Checks API for existing duplicate by phone or email.
  /// 2. If duplicate exists, loads existing person record via GET /api/persons/{id}
  ///    and caches it locally as the active profile.
  /// 3. If no duplicate exists, creates new person via POST /api/persons and saves locally.
  Future<ProfileSaveResult> saveInitialProfile(
    Map<String, dynamic> data, {
    String? token,
  }) async {
    final phone = data['phone'] as String?;
    final email = data['email'] as String?;

    // Step 1: Duplicate check
    final duplicate = await findDuplicateOnApi(phone: phone, email: email);

    if (duplicate != null) {
      // Step 2: Existing person found — load full details
      final fullPerson = await _apiService.getPersonById(duplicate.id);
      await _db.savePerson(fullPerson, DateTime.now());
      await _db.setLocalProfile(fullPerson.id, token: token);

      return ProfileSaveResult(
        person: fullPerson,
        wasExistingDuplicate: true,
        message: 'An existing profile was found using your contact information. '
            'We have loaded your family profile.',
      );
    }

    // Step 3: No existing duplicate — create via API
    final created = await _apiService.createPerson(data, token: token);
    await _db.savePerson(created, DateTime.now());
    await _db.setLocalProfile(created.id, token: token);

    return ProfileSaveResult(
      person: created,
      wasExistingDuplicate: false,
      message: 'Profile created successfully.',
    );
  }

  // ─── Profile Update Flow ───────────────────────────────────────────────────

  /// Updates an existing profile via PUT /api/persons/{id}:
  /// Ensures any duplicate match belongs to the same person ID.
  Future<Person> updateProfile(
    int currentProfileId,
    Map<String, dynamic> data, {
    String? token,
  }) async {
    final phone = data['phone'] as String?;
    final email = data['email'] as String?;

    // Check duplicate conflict on remote server
    final duplicate = await findDuplicateOnApi(phone: phone, email: email);
    if (duplicate != null && duplicate.id != currentProfileId) {
      throw PersonApiException(
        'The phone number or email entered belongs to another registered family member (${duplicate.fullName}).',
        409,
      );
    }

    final effectiveToken = token ?? await getLocalProfileToken();
    final updated = await _apiService.updatePerson(
      currentProfileId,
      data,
      token: effectiveToken,
    );

    await _db.savePerson(updated, DateTime.now());
    await _db.setLocalProfile(updated.id, token: effectiveToken);
    return updated;
  }

  // ─── Profile Synchronization ───────────────────────────────────────────────

  /// Synchronizes the active local profile with the remote backend.
  /// If the API is unreachable, preserves the existing cached record.
  Future<Person?> syncLocalProfile() async {
    final local = await getLocalProfile();
    if (local == null) return null;

    final remote = await _apiService.getPersonById(local.id);
    await _db.savePerson(remote, DateTime.now());
    return remote;
  }

  // ─── Family Directory / Cached Persons ─────────────────────────────────────

  /// Reads all cached family members directly from local SQLite.
  Future<List<Person>> getCachedPersons() async {
    final rows = await _db.getAllPersonRows();
    return rows.map(personDataToPerson).toList();
  }

  /// Reads a single cached person from local SQLite.
  Future<Person?> getCachedPersonById(int id) async {
    final row = await _db.getPersonRowById(id);
    return row != null ? personDataToPerson(row) : null;
  }

  /// Synchronizes family members list from API into local database.
  Future<List<Person>> syncPersons({
    String? search,
    String? gender,
    String? status,
    int page = 1,
    int perPage = 50,
  }) async {
    final remote = await _apiService.fetchPersons(
      search: search,
      gender: gender,
      status: status,
      page: page,
      perPage: perPage,
    );

    final now = DateTime.now();
    await _db.savePersons(remote, now);
    return remote;
  }

  /// Returns the timestamp of the last successful person sync.
  Future<DateTime?> getLastSyncedAt() => _db.getLastSyncedTimeForPersons();
}
