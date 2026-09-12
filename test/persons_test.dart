import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:family_tree_mobile/core/database/database.dart';
import 'package:family_tree_mobile/features/persons/models/person.dart';
import 'package:family_tree_mobile/features/persons/repositories/person_repository.dart';
import 'package:family_tree_mobile/features/persons/services/person_api_service.dart';
import 'package:family_tree_mobile/screens/profile/profile_screen.dart';
import 'package:family_tree_mobile/screens/home/home_screen.dart';

class MockPersonApiService extends PersonApiService {
  List<Person> personsToReturn = [];
  Person? personToReturnOnGet;
  Person? personToReturnOnCreate;
  Person? personToReturnOnUpdate;
  Exception? exceptionToThrow;

  int fetchCallCount = 0;
  int getByIdCallCount = 0;
  int createCallCount = 0;
  int updateCallCount = 0;
  int deleteCallCount = 0;

  MockPersonApiService({
    List<Person>? persons,
    this.personToReturnOnGet,
    this.personToReturnOnCreate,
    this.personToReturnOnUpdate,
    this.exceptionToThrow,
  }) : personsToReturn = persons ?? [];

  @override
  Future<List<Person>> fetchPersons({
    int page = 1,
    int perPage = 25,
    String? search,
    String? gender,
    String? status,
    String? maritalStatus,
    String? state,
  }) async {
    fetchCallCount++;
    if (exceptionToThrow != null) throw exceptionToThrow!;

    if (search != null && search.trim().isNotEmpty) {
      final s = search.trim().toLowerCase();
      return personsToReturn.where((p) {
        final phone = p.phone?.toLowerCase() ?? '';
        final email = p.email?.toLowerCase() ?? '';
        final name = p.fullName.toLowerCase();
        return phone.contains(s) || email.contains(s) || name.contains(s);
      }).toList();
    }
    return personsToReturn;
  }

  @override
  Future<Person> getPersonById(int id) async {
    getByIdCallCount++;
    if (exceptionToThrow != null) throw exceptionToThrow!;
    if (personToReturnOnGet != null && personToReturnOnGet!.id == id) {
      return personToReturnOnGet!;
    }
    final match = personsToReturn.firstWhere(
      (p) => p.id == id,
      orElse: () => Person(
        id: id,
        firstName: 'Fetched',
        lastName: 'Person',
        gender: 'male',
        maritalStatus: 'single',
        status: 'alive',
      ),
    );
    return match;
  }

  @override
  Future<Person> createPerson(
    Map<String, dynamic> data, {
    String? token,
  }) async {
    createCallCount++;
    if (exceptionToThrow != null) throw exceptionToThrow!;
    return personToReturnOnCreate ??
        Person(
          id: 77,
          title: data['title'] as String?,
          firstName: data['first_name'] as String? ?? 'Created',
          middleName: data['middle_name'] as String?,
          lastName: data['last_name'] as String? ?? 'User',
          gender: data['gender'] as String? ?? 'male',
          phone: data['phone'] as String?,
          email: data['email'] as String?,
          state: data['state'] as String?,
          maritalStatus: data['marital_status'] as String? ?? 'single',
          status: data['status'] as String? ?? 'alive',
          createdAt: DateTime.now(),
          updatedAt: DateTime.now(),
        );
  }

  @override
  Future<Person> updatePerson(
    int id,
    Map<String, dynamic> data, {
    String? token,
  }) async {
    updateCallCount++;
    if (exceptionToThrow != null) throw exceptionToThrow!;
    return personToReturnOnUpdate ??
        Person(
          id: id,
          title: data['title'] as String?,
          firstName: data['first_name'] as String? ?? 'Updated',
          middleName: data['middle_name'] as String?,
          lastName: data['last_name'] as String? ?? 'User',
          gender: data['gender'] as String? ?? 'male',
          phone: data['phone'] as String?,
          email: data['email'] as String?,
          state: data['state'] as String?,
          maritalStatus: data['marital_status'] as String? ?? 'single',
          status: data['status'] as String? ?? 'alive',
          createdAt: DateTime.now(),
          updatedAt: DateTime.now(),
        );
  }

  @override
  Future<void> deletePerson(int id, {String? token}) async {
    deleteCallCount++;
    if (exceptionToThrow != null) throw exceptionToThrow!;
  }
}

void main() {
  late AppDatabase db;

  setUpAll(() {
    dotenv.testLoad(fileInput: 'API_BASE_URL=https://api.example.com/api');
  });

  setUp(() {
    db = AppDatabase(NativeDatabase.memory());
  });

  tearDown(() async {
    await db.close();
  });

  group('Person Model Tests', () {
    test('1. JSON deserialization with full documented fields', () {
      final json = {
        'id': 10,
        'title': 'Chief',
        'first_name': 'Adewale',
        'middle_name': 'Babatunde',
        'last_name': 'Adeyemi',
        'gender': 'male',
        'date_of_birth': '1965-04-12',
        'place_of_birth': 'Ibadan',
        'nationality': 'Nigerian',
        'state': 'Oyo',
        'lga': 'Ibadan North',
        'village': 'Bodija',
        'home_address': '15 Heritage Way, Bodija, Ibadan',
        'current_address': '15 Heritage Way, Bodija, Ibadan',
        'occupation': 'Legal Practitioner',
        'company': 'Adeyemi & Co Chambers',
        'phone': '+2348021112233',
        'email': 'adewale.adeyemi@family.org',
        'religion': 'Christianity',
        'tribe': 'Yoruba',
        'marital_status': 'married',
        'blood_group': 'O+',
        'genotype': 'AA',
        'biography': 'Senior patriarch and founding partner of Adeyemi Chambers.',
        'passport': 'https://example.com/passport.jpg',
        'father_id': 1,
        'mother_id': 2,
        'status': 'alive',
        'created_at': '2026-07-23T14:30:00Z',
        'updated_at': '2026-07-23T14:30:00Z',
      };

      final person = Person.fromJson(json);

      expect(person.id, 10);
      expect(person.title, 'Chief');
      expect(person.firstName, 'Adewale');
      expect(person.middleName, 'Babatunde');
      expect(person.lastName, 'Adeyemi');
      expect(person.fullName, 'Chief Adewale Babatunde Adeyemi');
      expect(person.shortName, 'Adewale Adeyemi');
      expect(person.initials, 'AA');
      expect(person.gender, 'male');
      expect(person.dateOfBirth, '1965-04-12');
      expect(person.state, 'Oyo');
      expect(person.maritalStatus, 'married');
      expect(person.bloodGroup, 'O+');
      expect(person.genotype, 'AA');
      expect(person.status, 'alive');
    });

    test('2. toRequestBody produces exact documented API field names', () {
      const person = Person(
        id: 10,
        title: 'Chief',
        firstName: 'Adewale',
        middleName: 'Babatunde',
        lastName: 'Adeyemi',
        gender: 'male',
        dateOfBirth: '1965-04-12',
        nationality: 'Nigerian',
        state: 'Oyo',
        phone: '+2348021112233',
        email: 'adewale@example.com',
        maritalStatus: 'married',
        status: 'alive',
      );

      final body = person.toRequestBody();

      expect(body['title'], 'Chief');
      expect(body['first_name'], 'Adewale');
      expect(body['middle_name'], 'Babatunde');
      expect(body['last_name'], 'Adeyemi');
      expect(body['gender'], 'male');
      expect(body['date_of_birth'], '1965-04-12');
      expect(body['nationality'], 'Nigerian');
      expect(body['state'], 'Oyo');
      expect(body['phone'], '+2348021112233');
      expect(body['email'], 'adewale@example.com');
      expect(body['marital_status'], 'married');
      expect(body['status'], 'alive');
    });

    test('3. Phone and email normalization rules', () {
      // Phone normalization: ignores whitespace, dashes, brackets
      expect(
        PersonRepository.isPhoneMatch('08012345678', '080 1234 5678'),
        isTrue,
      );
      // Compares Nigerian local (080...) with international (+23480...) format
      expect(
        PersonRepository.isPhoneMatch('08012345678', '+2348012345678'),
        isTrue,
      );
      // Different phone numbers should not match
      expect(
        PersonRepository.isPhoneMatch('08012345678', '08099999999'),
        isFalse,
      );

      // Email normalization: case-insensitive
      expect(
        PersonRepository.isEmailMatch('User@Example.com', 'user@example.com'),
        isTrue,
      );
      expect(
        PersonRepository.isEmailMatch('adewale@family.org', 'different@family.org'),
        isFalse,
      );
    });
  });

  group('Person Drift SQLite Persistence Tests', () {
    test('4. Insert and retrieve Person from Drift database', () async {
      const person = Person(
        id: 15,
        title: 'Alhaji',
        firstName: 'Ibrahim',
        lastName: 'Salman',
        gender: 'male',
        phone: '+2348011223344',
        email: 'ibrahim@salman.org',
        maritalStatus: 'married',
        status: 'alive',
      );

      await db.savePerson(person, DateTime.now());

      final row = await db.getPersonRowById(15);
      expect(row, isNotNull);
      expect(row!.firstName, 'Ibrahim');
      expect(row!.lastName, 'Salman');

      final converted = personDataToPerson(row);
      expect(converted.id, 15);
      expect(converted.fullName, 'Alhaji Ibrahim Salman');
      expect(converted.phone, '+2348011223344');
    });

    test('5. Local profile pointer persistence and retrieval', () async {
      const person = Person(
        id: 20,
        firstName: 'Fatima',
        lastName: 'Salman',
        gender: 'female',
        maritalStatus: 'single',
        status: 'alive',
      );

      await db.savePerson(person, DateTime.now());
      await db.setLocalProfile(20, token: 'sanctum_test_token_123');

      final localProfileRow = await db.getLocalProfileRow();
      expect(localProfileRow, isNotNull);
      expect(localProfileRow!.personId, 20);
      expect(localProfileRow.token, 'sanctum_test_token_123');

      final repo = PersonRepository(database: db);
      final profile = await repo.getLocalProfile();
      expect(profile, isNotNull);
      expect(profile!.id, 20);
      expect(profile.firstName, 'Fatima');

      final token = await repo.getLocalProfileToken();
      expect(token, 'sanctum_test_token_123');
    });
  });

  group('Profile / Person Flows (Scenarios A through H)', () {
    test('Scenario A — First installation: No local profile -> POST /api/persons -> save locally', () async {
      final mockApi = MockPersonApiService();
      final repo = PersonRepository(apiService: mockApi, database: db);

      // Verify no local profile initially
      expect(await repo.hasLocalProfile(), isFalse);

      // Submit new person registration
      final result = await repo.saveInitialProfile({
        'first_name': 'NewUser',
        'last_name': 'Salman',
        'gender': 'male',
        'phone': '08099887766',
        'email': 'newuser@salman.org',
        'marital_status': 'single',
        'status': 'alive',
      }, token: 'token_abc');

      expect(result.wasExistingDuplicate, isFalse);
      expect(result.person.firstName, 'NewUser');
      expect(mockApi.createCallCount, 1);

      // Verify saved in local SQLite
      final localProfile = await repo.getLocalProfile();
      expect(localProfile, isNotNull);
      expect(localProfile!.id, 77);

      final token = await repo.getLocalProfileToken();
      expect(token, 'token_abc');
    });

    test('Scenario B — Existing phone: Duplicate found on API -> GET /api/persons/{id} -> save locally', () async {
      final existingRemotePerson = Person(
        id: 42,
        title: 'Dr.',
        firstName: 'Tunde',
        lastName: 'Adeyemi',
        gender: 'male',
        phone: '+2348012345678',
        email: 'tunde@example.com',
        maritalStatus: 'married',
        status: 'alive',
      );

      final mockApi = MockPersonApiService(
        persons: [existingRemotePerson],
        personToReturnOnGet: existingRemotePerson,
      );
      final repo = PersonRepository(apiService: mockApi, database: db);

      // User enters local format: 080 1234 5678 (matches +2348012345678)
      final result = await repo.saveInitialProfile({
        'first_name': 'Tunde',
        'last_name': 'Adeyemi',
        'gender': 'male',
        'phone': '080 1234 5678',
        'marital_status': 'married',
        'status': 'alive',
      });

      // Crucial requirement: Do NOT create another person
      expect(mockApi.createCallCount, 0);
      expect(result.wasExistingDuplicate, isTrue);
      expect(result.person.id, 42);
      expect(result.person.fullName, 'Dr. Tunde Adeyemi');

      // Verify saved locally as the user profile
      final local = await repo.getLocalProfile();
      expect(local, isNotNull);
      expect(local!.id, 42);
      expect(local.phone, '+2348012345678');
    });

    test('Scenario C — Existing email: Duplicate found on API -> loads existing profile', () async {
      final existingRemotePerson = Person(
        id: 55,
        firstName: 'Amina',
        lastName: 'Bello',
        gender: 'female',
        email: 'amina@family.org',
        phone: '+2348055554444',
        maritalStatus: 'single',
        status: 'alive',
      );

      final mockApi = MockPersonApiService(
        persons: [existingRemotePerson],
        personToReturnOnGet: existingRemotePerson,
      );
      final repo = PersonRepository(apiService: mockApi, database: db);

      // User enters uppercase email
      final result = await repo.saveInitialProfile({
        'first_name': 'Amina',
        'last_name': 'Bello',
        'gender': 'female',
        'email': 'AMINA@FAMILY.ORG',
        'marital_status': 'single',
        'status': 'alive',
      });

      expect(mockApi.createCallCount, 0);
      expect(result.wasExistingDuplicate, isTrue);
      expect(result.person.id, 55);

      final local = await repo.getLocalProfile();
      expect(local, isNotNull);
      expect(local!.id, 55);
      expect(local.email, 'amina@family.org');
    });

    test('Scenario D — Existing local profile: Loads immediately from SQLite without API calls', () async {
      const cachedProfile = Person(
        id: 101,
        title: 'Engr.',
        firstName: 'Adebayo',
        lastName: 'Salman',
        gender: 'male',
        maritalStatus: 'married',
        status: 'alive',
      );

      await db.savePerson(cachedProfile, DateTime.now());
      await db.setLocalProfile(101);

      final mockApi = MockPersonApiService();
      final repo = PersonRepository(apiService: mockApi, database: db);

      final local = await repo.getLocalProfile();
      expect(local, isNotNull);
      expect(local!.id, 101);
      expect(local.fullName, 'Engr. Adebayo Salman');
      // No API calls made to load local profile
      expect(mockApi.fetchCallCount, 0);
      expect(mockApi.getByIdCallCount, 0);
    });

    test('Scenario E — Edit profile: PUT /api/persons/{id} updates remote and local cache', () async {
      const initialProfile = Person(
        id: 88,
        firstName: 'Kola',
        lastName: 'Salman',
        gender: 'male',
        phone: '+2348022223333',
        email: 'kola@salman.org',
        maritalStatus: 'single',
        status: 'alive',
      );

      await db.savePerson(initialProfile, DateTime.now());
      await db.setLocalProfile(88);

      final updatedRemote = Person(
        id: 88,
        firstName: 'Kola',
        lastName: 'Salman',
        gender: 'male',
        phone: '+2348022223333',
        email: 'kola.updated@salman.org',
        occupation: 'Senior Software Engineer',
        maritalStatus: 'married',
        status: 'alive',
      );

      final mockApi = MockPersonApiService(
        personToReturnOnUpdate: updatedRemote,
      );
      final repo = PersonRepository(apiService: mockApi, database: db);

      final updated = await repo.updateProfile(88, {
        'first_name': 'Kola',
        'last_name': 'Salman',
        'gender': 'male',
        'email': 'kola.updated@salman.org',
        'occupation': 'Senior Software Engineer',
        'marital_status': 'married',
        'status': 'alive',
      });

      expect(mockApi.updateCallCount, 1);
      expect(updated.occupation, 'Senior Software Engineer');
      expect(updated.maritalStatus, 'married');

      // Local storage must be updated immediately
      final cached = await repo.getLocalProfile();
      expect(cached!.occupation, 'Senior Software Engineer');
      expect(cached.maritalStatus, 'married');
    });

    test('Scenario F — Duplicate during update: Blocks update when phone/email belongs to someone else', () async {
      const currentProfile = Person(
        id: 10,
        firstName: 'CurrentUser',
        lastName: 'Salman',
        gender: 'male',
        phone: '+2348011111111',
        email: 'current@salman.org',
        maritalStatus: 'single',
        status: 'alive',
      );

      final anotherPerson = Person(
        id: 99,
        firstName: 'Other',
        lastName: 'Member',
        gender: 'female',
        phone: '+2348099999999',
        email: 'other@salman.org',
        maritalStatus: 'married',
        status: 'alive',
      );

      await db.savePerson(currentProfile, DateTime.now());
      await db.setLocalProfile(10);

      final mockApi = MockPersonApiService(
        persons: [anotherPerson],
      );
      final repo = PersonRepository(apiService: mockApi, database: db);

      // Attempting to change email to another person's email
      expect(
        () => repo.updateProfile(10, {
          'first_name': 'CurrentUser',
          'last_name': 'Salman',
          'gender': 'male',
          'email': 'other@salman.org',
          'marital_status': 'single',
          'status': 'alive',
        }),
        throwsA(isA<PersonApiException>()),
      );

      // Remote update was NOT called
      expect(mockApi.updateCallCount, 0);

      // Current local profile remains completely intact
      final cached = await repo.getLocalProfile();
      expect(cached!.email, 'current@salman.org');
    });

    test('Scenario G — Offline: Cached profile remains available without network access', () async {
      const offlineProfile = Person(
        id: 60,
        firstName: 'Zainab',
        lastName: 'Salman',
        gender: 'female',
        maritalStatus: 'married',
        status: 'alive',
      );

      await db.savePerson(offlineProfile, DateTime.now());
      await db.setLocalProfile(60);

      // API throws connection error (offline)
      final mockApi = MockPersonApiService(
        exceptionToThrow: PersonApiException('No internet connection or server unavailable.'),
      );
      final repo = PersonRepository(apiService: mockApi, database: db);

      // Local profile is still available
      final local = await repo.getLocalProfile();
      expect(local, isNotNull);
      expect(local!.firstName, 'Zainab');

      // Attempting sync throws exception but keeps cached profile
      expect(() => repo.syncLocalProfile(), throwsA(isA<PersonApiException>()));

      final preserved = await repo.getLocalProfile();
      expect(preserved, isNotNull);
      expect(preserved!.id, 60);
      expect(preserved.firstName, 'Zainab');
    });

    test('Scenario H — API failure during creation: Does not create fake/invalid local record', () async {
      final mockApi = MockPersonApiService(
        exceptionToThrow: PersonApiException('Internal Server Error', 500),
      );
      final repo = PersonRepository(apiService: mockApi, database: db);

      expect(
        () => repo.saveInitialProfile({
          'first_name': 'Failing',
          'last_name': 'User',
          'gender': 'male',
          'marital_status': 'single',
          'status': 'alive',
        }),
        throwsA(isA<PersonApiException>()),
      );

      // No fake local profile record created
      expect(await repo.hasLocalProfile(), isFalse);
      expect(await repo.getLocalProfile(), isNull);
    });
  });

  group('Profile and Home Widget Tests', () {
    testWidgets('ProfileScreen renders cached local profile immediately', (tester) async {
      const cached = Person(
        id: 33,
        title: 'Alhaja',
        firstName: 'Mariam',
        lastName: 'Salman',
        gender: 'female',
        phone: '+2348077665544',
        email: 'mariam@salman.org',
        state: 'Kwara',
        maritalStatus: 'married',
        status: 'alive',
      );

      await db.savePerson(cached, DateTime.now());
      await db.setLocalProfile(33);

      final repo = PersonRepository(database: db);

      tester.view.physicalSize = const Size(1080, 2400);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      await tester.pumpWidget(
        MaterialApp(
          home: ProfileScreen(repository: repo),
        ),
      );

      await tester.pumpAndSettle();

      expect(find.text('Alhaja Mariam Salman'), findsOneWidget);
      expect(find.text('+2348077665544'), findsOneWidget);
      expect(find.text('mariam@salman.org'), findsOneWidget);
      expect(find.text('Kwara State'), findsOneWidget);
      expect(find.byKey(const Key('profile_edit_button')), findsOneWidget);
      expect(find.byKey(const Key('profile_sync_button')), findsOneWidget);
    });

    testWidgets('ProfileScreen shows empty state when no local profile exists', (tester) async {
      final repo = PersonRepository(database: db);

      await tester.pumpWidget(
        MaterialApp(
          home: ProfileScreen(repository: repo),
        ),
      );

      await tester.pumpAndSettle();

      expect(find.text('No Profile Configured'), findsOneWidget);
      expect(find.text('Set Up Profile'), findsOneWidget);
    });

    testWidgets('HomeScreen dynamically displays local profile user name', (tester) async {
      const userProfile = Person(
        id: 99,
        firstName: 'Babatunde',
        lastName: 'Salman',
        gender: 'male',
        maritalStatus: 'married',
        status: 'alive',
      );

      await db.savePerson(userProfile, DateTime.now());
      await db.setLocalProfile(99);

      final repo = PersonRepository(database: db);

      await tester.pumpWidget(
        MaterialApp(
          home: HomeScreen(repository: repo),
        ),
      );

      await tester.pumpAndSettle();

      expect(find.text('Hi, Babatunde 👋'), findsOneWidget);
    });

    testWidgets('HomeScreen displays setup banner when no local profile exists', (tester) async {
      final repo = PersonRepository(database: db);

      await tester.pumpWidget(
        MaterialApp(
          home: HomeScreen(repository: repo),
        ),
      );

      await tester.pumpAndSettle();

      expect(find.text('Hi, Family Member 👋'), findsOneWidget);
      expect(find.text('Set Up Your Profile'), findsOneWidget);
      expect(find.text('Get Started'), findsOneWidget);
    });
  });
}
