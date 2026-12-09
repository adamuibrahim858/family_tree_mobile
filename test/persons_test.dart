import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:family_tree_mobile/core/data/prototype_data.dart';
import 'package:family_tree_mobile/core/database/database.dart';
import 'package:family_tree_mobile/features/auth/services/auth_api_service.dart';
import 'package:family_tree_mobile/features/persons/models/person.dart';
import 'package:family_tree_mobile/features/persons/repositories/person_repository.dart';
import 'package:family_tree_mobile/features/persons/services/person_api_service.dart';
import 'package:family_tree_mobile/screens/chats/chats_screen.dart';
import 'package:family_tree_mobile/screens/histories/histories_screen.dart';
import 'package:family_tree_mobile/screens/home/home_screen.dart';
import 'package:family_tree_mobile/screens/notifications/notifications_screen.dart';
import 'package:family_tree_mobile/screens/profile/profile_screen.dart';
import 'package:family_tree_mobile/screens/tree/tree_screen.dart';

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
    int perPage = 50,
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
    return personsToReturn.firstWhere(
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
  }

  @override
  Future<Person> createPerson(
    Map<String, dynamic> data, {
    String? token,
  }) async {
    createCallCount++;
    if (exceptionToThrow != null) throw exceptionToThrow!;
    return personToReturnOnCreate ??
        Person.fromJson({...data, 'id': 77});
  }

  @override
  Future<Person> updatePerson(
    int id,
    Map<String, dynamic> data, {
    String? token,
  }) async {
    updateCallCount++;
    if (exceptionToThrow != null) throw exceptionToThrow!;
    return personToReturnOnUpdate ?? Person.fromJson({...data, 'id': id});
  }
}

void main() {
  late AppDatabase db;

  setUpAll(() {
    dotenv.testLoad(fileInput: 'API_BASE_URL=http://127.0.0.1:8000/api');
  });

  setUp(() {
    db = AppDatabase(NativeDatabase.memory());
  });

  tearDown(() async {
    await db.close();
  });

  group('Person Model & Auth Session Tests', () {
    test('1. Person.fromJson and toRequestBody alignment with family-app', () {
      final json = {
        'id': 10,
        'title': 'Chief',
        'first_name': 'Adewale',
        'middle_name': 'Babatunde',
        'last_name': 'Adeyemi',
        'gender': 'male',
        'date_of_birth': '1965-04-12',
        'nationality': 'Nigerian',
        'state': 'Oyo',
        'phone': '+2348021112233',
        'email': 'adewale.adeyemi@family.org',
        'marital_status': 'married',
        'status': 'alive',
      };

      final person = Person.fromJson(json);
      expect(person.fullName, 'Chief Adewale Babatunde Adeyemi');
      expect(person.toRequestBody()['first_name'], 'Adewale');
      expect(person.toRequestBody()['marital_status'], 'married');
    });

    test('2. Phone and email normalization rules', () {
      expect(PersonRepository.isPhoneMatch('08012345678', '+2348012345678'), isTrue);
      expect(PersonRepository.isEmailMatch('User@Example.com', 'user@example.com'), isTrue);
    });

    test('3. Duplicate detection binds existing API person without recreating', () async {
      const existingRemote = Person(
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
        persons: [existingRemote],
        personToReturnOnGet: existingRemote,
      );
      final repo = PersonRepository(apiService: mockApi, database: db);

      final result = await repo.saveInitialProfile({
        'first_name': 'Tunde',
        'last_name': 'Adeyemi',
        'gender': 'male',
        'phone': '080 1234 5678',
        'marital_status': 'married',
        'status': 'alive',
      });

      expect(mockApi.createCallCount, 0);
      expect(result.wasExistingDuplicate, isTrue);
      expect(result.person.id, 42);
    });

    test('4. Auth session saves Sanctum token and binds linked Person', () async {
      const linked = Person(
        id: 50,
        firstName: 'Ibrahim',
        lastName: 'Salman',
        gender: 'male',
        maritalStatus: 'married',
        status: 'alive',
      );
      final repo = PersonRepository(database: db);

      await repo.saveAuthSession(
        const AuthSessionResult(
          userId: 5,
          name: 'Ibrahim Salman',
          email: 'ibrahim@salman.org',
          role: 'editor',
          accessToken: 'sanctum_jwt_token_xyz',
          linkedPerson: linked,
        ),
      );

      expect(await repo.getLocalProfileToken(), 'sanctum_jwt_token_xyz');
      expect((await repo.getLocalProfile())?.id, 50);
    });

    test('5. PrototypeData.seedIfEmpty populates all tables and default profile', () async {
      await PrototypeData.seedIfEmpty(db);
      final repo = PersonRepository(database: db);
      expect((await repo.getCachedPersons()).length, PrototypeData.persons.length);
      expect((await repo.getLocalProfile())?.firstName, 'Ibrahim');
    });
  });

  group('Balanced Screen Widget Tests', () {
    testWidgets('ProfileScreen renders cached profile and auth button', (tester) async {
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

      await tester.pumpWidget(MaterialApp(home: ProfileScreen(repository: repo)));
      await tester.pumpAndSettle();

      expect(find.text('Alhaja Mariam Salman'), findsOneWidget);
      expect(find.byKey(const Key('profile_auth_button')), findsOneWidget);
      expect(find.byKey(const Key('profile_edit_button')), findsOneWidget);
      expect(find.byKey(const Key('profile_sync_button')), findsOneWidget);
    });

    testWidgets('TreeScreen, HistoriesScreen, ChatsScreen, NotificationsScreen, HomeScreen render cleanly', (tester) async {
      await PrototypeData.seedIfEmpty(db);
      final repo = PersonRepository(database: db);

      await tester.pumpWidget(MaterialApp(home: HomeScreen(repository: repo)));
      await tester.pumpAndSettle();
      expect(find.text('Hi, Ibrahim 👋'), findsOneWidget);

      await tester.pumpWidget(MaterialApp(home: TreeScreen(repository: repo)));
      await tester.pumpAndSettle();
      expect(find.text('Family Tree'), findsOneWidget);
      expect(find.text('Salman Adeyemi'), findsOneWidget);
      expect(find.text('You'), findsOneWidget);

      await tester.pumpWidget(const MaterialApp(home: HistoriesScreen()));
      await tester.pumpAndSettle();
      expect(find.text('Family Histories'), findsOneWidget);
      expect(find.text('1938'), findsOneWidget);

      await tester.pumpWidget(const MaterialApp(home: ChatsScreen()));
      await tester.pumpAndSettle();
      expect(find.text('Family Chats'), findsOneWidget);

      await tester.pumpWidget(MaterialApp(home: NotificationsScreen(personRepository: repo)));
      await tester.pumpAndSettle();
      expect(find.text('Notifications'), findsOneWidget);
    });
  });
}
