import 'package:family_tree_mobile/core/database/database.dart';
import 'package:family_tree_mobile/core/security/secure_token_storage.dart';
import 'package:family_tree_mobile/features/auth/services/auth_api_service.dart';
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
  final SecureTokenStorage _tokenStorage;

  PersonRepository({
    PersonApiService? apiService,
    AppDatabase? database,
    SecureTokenStorage? tokenStorage,
  })  : _apiService = apiService ?? PersonApiService(),
        _db = database ?? AppDatabase.instance,
        _tokenStorage = tokenStorage ?? SecureTokenStorage.instance;

  Future<void> _prepare() => _db.ensureSeeded();

  // ─── Local Profile & Auth Session Access ───────────────────────────────────

  Future<Person?> getLocalProfile() async {
    await _prepare();
    final profileRow = await _db.getLocalProfileRow();
    if (profileRow == null) return null;

    final personRow = await _db.getPersonRowById(profileRow.personId);
    if (personRow == null) return null;

    return personDataToPerson(personRow);
  }

  Future<bool> hasLocalProfile() async {
    await _prepare();
    final row = await _db.getLocalProfileRow();
    return row != null;
  }

  Future<String?> getLocalProfileToken() async {
    await _prepare();
    final secureToken = await _tokenStorage.readToken();
    if (secureToken != null && secureToken.isNotEmpty) {
      return secureToken;
    }

    // Migrate any legacy plaintext SQLite token into encrypted storage.
    final row = await _db.getLocalProfileRow();
    final legacyToken = row?.token?.trim();
    if (legacyToken != null && legacyToken.isNotEmpty) {
      await _tokenStorage.writeToken(legacyToken);
      await _db.setLocalProfile(row!.personId, token: null);
      return legacyToken;
    }
    return null;
  }

  Future<void> clearLocalProfile() async {
    await _prepare();
    await _tokenStorage.deleteToken();
    await _db.clearLocalProfile();
  }

  /// Stores the Sanctum Bearer token in encrypted platform storage and binds
  /// the linked [Person] (if returned by Laravel) as the active local profile.
  Future<Person?> saveAuthSession(AuthSessionResult session) async {
    await _prepare();
    await _tokenStorage.writeToken(session.accessToken);

    if (session.linkedPerson != null) {
      await _db.savePerson(session.linkedPerson!, DateTime.now());
      await _db.setLocalProfile(session.linkedPerson!.id, token: null);
      return session.linkedPerson;
    }

    final existingRow = await _db.getLocalProfileRow();
    if (existingRow != null) {
      await _db.setLocalProfile(existingRow.personId, token: null);
      return getLocalProfile();
    }

    return null;
  }

  Future<void> clearAuthToken() async {
    await _prepare();
    await _tokenStorage.deleteToken();
    final existingRow = await _db.getLocalProfileRow();
    if (existingRow != null) {
      await _db.setLocalProfile(existingRow.personId, token: null);
    }
  }

  // ─── Duplicate Detection & Normalization ───────────────────────────────────

  static String normalizePhone(String raw) {
    return raw.replaceAll(RegExp(r'[\s\-\(\)\.]'), '').trim();
  }

  static String phoneSignificantDigits(String phone) {
    final digits = phone.replaceAll(RegExp(r'\D'), '');
    if (digits.length > 10) {
      return digits.substring(digits.length - 10);
    }
    return digits;
  }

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

  static bool isEmailMatch(String? emailA, String? emailB) {
    if (emailA == null || emailB == null) return false;
    final a = emailA.trim().toLowerCase();
    final b = emailB.trim().toLowerCase();
    return a.isNotEmpty && a == b;
  }

  Future<Person?> findDuplicateOnApi({String? phone, String? email}) async {
    if (phone != null && phone.trim().isNotEmpty) {
      final normalized = normalizePhone(phone);
      final sigDigits = phoneSignificantDigits(normalized);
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

  // ─── Profile Creation & Member Management ──────────────────────────────────

  Future<ProfileSaveResult> saveInitialProfile(
    Map<String, dynamic> data, {
    String? token,
  }) async {
    await _prepare();
    final phone = data['phone'] as String?;
    final email = data['email'] as String?;
    final effectiveToken = token ?? await getLocalProfileToken();

    final duplicate = await findDuplicateOnApi(phone: phone, email: email);
    if (duplicate != null) {
      final fullPerson = await _apiService.getPersonById(duplicate.id);
      await _db.savePerson(fullPerson, DateTime.now());
      await _db.setLocalProfile(fullPerson.id, token: effectiveToken);

      return ProfileSaveResult(
        person: fullPerson,
        wasExistingDuplicate: true,
        message: 'An existing profile was found using your contact information. '
            'We have loaded your family profile.',
      );
    }

    final created = await _apiService.createPerson(data, token: effectiveToken);
    await _db.savePerson(created, DateTime.now());
    await _db.setLocalProfile(created.id, token: effectiveToken);

    return ProfileSaveResult(
      person: created,
      wasExistingDuplicate: false,
      message: 'Profile created successfully.',
    );
  }

  Future<Person> createPerson(
    Map<String, dynamic> data, {
    String? token,
  }) async {
    await _prepare();
    final effectiveToken = token ?? await getLocalProfileToken();
    final created = await _apiService.createPerson(data, token: effectiveToken);
    await _db.savePerson(created, DateTime.now());
    return created;
  }

  Future<Person> updateProfile(
    int currentProfileId,
    Map<String, dynamic> data, {
    String? token,
  }) async {
    await _prepare();
    final phone = data['phone'] as String?;
    final email = data['email'] as String?;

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
    await _db.setLocalProfile(updated.id, token: null);
    return updated;
  }

  Future<Person?> syncLocalProfile() async {
    await _prepare();
    final local = await getLocalProfile();
    if (local == null) return null;

    final remote = await _apiService.getPersonById(local.id);
    await _db.savePerson(remote, DateTime.now());
    return remote;
  }

  // ─── Family Directory / Sync ───────────────────────────────────────────────

  Future<List<Person>> getCachedPersons() async {
    await _prepare();
    final rows = await _db.getAllPersonRows();
    return rows.map(personDataToPerson).toList();
  }

  Future<Person?> getCachedPersonById(int id) async {
    await _prepare();
    final row = await _db.getPersonRowById(id);
    return row != null ? personDataToPerson(row) : null;
  }

  Future<List<Person>> syncPersons({
    String? search,
    String? gender,
    String? status,
    int page = 1,
    int perPage = 100,
  }) async {
    await _prepare();
    final isFullSync =
        search == null && gender == null && status == null && page == 1;

    final allRemote = <Person>[];
    if (isFullSync) {
      for (var currentPage = 1; currentPage <= 50; currentPage++) {
        final batch = await _apiService.fetchPersons(
          page: currentPage,
          perPage: perPage,
        );
        allRemote.addAll(batch);
        if (batch.length < perPage) break;
      }
    } else {
      final batch = await _apiService.fetchPersons(
        search: search,
        gender: gender,
        status: status,
        page: page,
        perPage: perPage,
      );
      allRemote.addAll(batch);
    }

    final now = DateTime.now();
    await _db.savePersons(allRemote, now);
    if (isFullSync) {
      await _db.removeStalePersons(allRemote.map((p) => p.id).toList());
    }
    return allRemote;
  }

  Future<Map<String, dynamic>?> fetchRemoteRelationship(
    int personAId,
    int personBId,
  ) async {
    final token = await getLocalProfileToken();
    return _apiService.fetchRelationship(
      personAId,
      personBId,
      token: token,
    );
  }

  Future<DateTime?> getLastSyncedAt() async {
    await _prepare();
    return _db.getLastSyncedTimeForPersons();
  }
}
