import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:family_tree_mobile/core/data/prototype_data.dart';
import 'package:family_tree_mobile/core/database/database.dart';
import 'package:family_tree_mobile/features/persons/models/person.dart';
import 'package:family_tree_mobile/features/persons/repositories/person_repository.dart';
import 'package:family_tree_mobile/screens/chats/chats_screen.dart';
import 'package:family_tree_mobile/screens/histories/histories_screen.dart';
import 'package:family_tree_mobile/screens/home/home_screen.dart';
import 'package:family_tree_mobile/screens/notifications/notifications_screen.dart';
import 'package:family_tree_mobile/screens/profile/profile_screen.dart';
import 'package:family_tree_mobile/screens/tree/tree_screen.dart';

void main() {
  late AppDatabase db;

  setUp(() {
    db = AppDatabase(NativeDatabase.memory());
  });

  tearDown(() async {
    await db.close();
  });

  group('Person Model & Normalization Unit Tests', () {
    test('1. Person.fromJson parses full payload accurately', () {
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
        'biography':
            'Senior patriarch and founding partner of Adeyemi Chambers.',
        'passport': 'assets/images/tree_logo.png',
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

    test('2. toRequestBody produces expected field names', () {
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
      expect(
        PersonRepository.isPhoneMatch('08012345678', '080 1234 5678'),
        isTrue,
      );
      expect(
        PersonRepository.isPhoneMatch('08012345678', '+2348012345678'),
        isTrue,
      );
      expect(
        PersonRepository.isPhoneMatch('08012345678', '08099999999'),
        isFalse,
      );
      expect(
        PersonRepository.isEmailMatch('User@Example.com', 'user@example.com'),
        isTrue,
      );
      expect(
        PersonRepository.isEmailMatch(
          'adewale@family.org',
          'different@family.org',
        ),
        isFalse,
      );
    });
  });

  group('Person Drift SQLite & Prototype Persistence Tests', () {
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
      expect(row.lastName, 'Salman');

      final converted = personDataToPerson(row);
      expect(converted.id, 15);
      expect(converted.fullName, 'Alhaji Ibrahim Salman');
      expect(converted.phone, '+2348011223344');
    });

    test(
      '5. PrototypeData.seedIfEmpty populates all tables and default local profile',
      () async {
        await PrototypeData.seedIfEmpty(db);

        final repo = PersonRepository(database: db);
        final members = await repo.getCachedPersons();
        final profile = await repo.getLocalProfile();

        expect(members.length, PrototypeData.persons.length);
        expect(profile, isNotNull);
        expect(profile!.id, PrototypeData.defaultLocalProfileId);
        expect(profile.firstName, 'Ibrahim');
      },
    );

    test('6. Local initial profile creation and duplicate matching', () async {
      final repo = PersonRepository(database: db);
      expect(await repo.hasLocalProfile(), isFalse);

      final createdResult = await repo.saveInitialProfile({
        'first_name': 'NewUser',
        'last_name': 'Salman',
        'gender': 'male',
        'phone': '+2348099887766',
        'email': 'newuser@salman.org',
        'marital_status': 'single',
        'status': 'alive',
      });

      expect(createdResult.wasExistingDuplicate, isFalse);
      expect(createdResult.person.firstName, 'NewUser');

      // Matching local format phone binds existing profile rather than duplicating
      final dupResult = await repo.saveInitialProfile({
        'first_name': 'NewUser',
        'last_name': 'Salman',
        'gender': 'male',
        'phone': '080 9988 7766',
        'marital_status': 'single',
        'status': 'alive',
      });

      expect(dupResult.wasExistingDuplicate, isTrue);
      expect(dupResult.person.id, createdResult.person.id);
    });

    test('7. Local profile update and conflict check', () async {
      const user1 = Person(
        id: 10,
        firstName: 'CurrentUser',
        lastName: 'Salman',
        gender: 'male',
        phone: '+2348011111111',
        email: 'current@salman.org',
        maritalStatus: 'single',
        status: 'alive',
      );
      const user2 = Person(
        id: 20,
        firstName: 'Other',
        lastName: 'Member',
        gender: 'female',
        phone: '+2348099999999',
        email: 'other@salman.org',
        maritalStatus: 'married',
        status: 'alive',
      );

      await db.savePersons([user1, user2], DateTime.now());
      await db.setLocalProfile(10);

      final repo = PersonRepository(database: db);

      await expectLater(
        repo.updateProfile(10, {
          'first_name': 'CurrentUser',
          'last_name': 'Salman',
          'gender': 'male',
          'email': 'other@salman.org',
          'marital_status': 'single',
          'status': 'alive',
        }),
        throwsA(isA<PersonConflictException>()),
      );

      final updated = await repo.updateProfile(10, {
        'first_name': 'CurrentUser',
        'last_name': 'Salman',
        'gender': 'male',
        'email': 'current.new@salman.org',
        'occupation': 'Engineer',
        'marital_status': 'married',
        'status': 'alive',
      });

      expect(updated.occupation, 'Engineer');
      expect(updated.maritalStatus, 'married');
    });
  });

  group('Prototype Screen Widget Tests', () {
    testWidgets('ProfileScreen renders cached local profile immediately', (
      tester,
    ) async {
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
        MaterialApp(home: ProfileScreen(repository: repo)),
      );

      await tester.pumpAndSettle();

      expect(find.text('Alhaja Mariam Salman'), findsOneWidget);
      expect(find.text('+2348077665544'), findsOneWidget);
      expect(find.text('mariam@salman.org'), findsOneWidget);
      expect(find.text('Kwara State'), findsOneWidget);
      expect(find.byKey(const Key('profile_edit_button')), findsOneWidget);
      expect(find.byKey(const Key('profile_sync_button')), findsOneWidget);
    });

    testWidgets('HomeScreen displays local profile user name', (tester) async {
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

      await tester.pumpWidget(MaterialApp(home: HomeScreen(repository: repo)));

      await tester.pumpAndSettle();
      expect(find.text('Hi, Babatunde 👋'), findsOneWidget);
    });

    testWidgets(
      'TreeScreen, HistoriesScreen, ChatsScreen, NotificationsScreen render static prototype data',
      (tester) async {
        await PrototypeData.seedIfEmpty(db);
        final repo = PersonRepository(database: db);

        await tester.pumpWidget(
          MaterialApp(home: TreeScreen(repository: repo)),
        );
        await tester.pumpAndSettle();
        expect(find.text('Family Tree'), findsOneWidget);
        expect(find.text('Salman Adeyemi'), findsOneWidget);
        expect(find.text('You'), findsOneWidget);
        expect(find.text('Father'), findsOneWidget);
        expect(find.text('Home'), findsOneWidget);

        await tester.tap(find.text('List'));
        await tester.pumpAndSettle();
        expect(find.text('Generation 1 • Founders & Elders'), findsOneWidget);

        await tester.pumpWidget(const MaterialApp(home: HistoriesScreen()));
        await tester.pumpAndSettle();
        expect(find.text('Family Histories'), findsOneWidget);
        expect(find.text('1938'), findsOneWidget);
        expect(find.text('Home'), findsOneWidget);

        await tester.pumpWidget(const MaterialApp(home: ChatsScreen()));
        await tester.pumpAndSettle();
        expect(find.text('Family Chats'), findsOneWidget);
        expect(find.text('Salman Family General'), findsOneWidget);
        expect(find.text('Home'), findsOneWidget);

        await tester.pumpWidget(const MaterialApp(home: NotificationsScreen()));
        await tester.pumpAndSettle();
        expect(find.text('Notifications'), findsOneWidget);
        expect(find.text('Reunion 2026 Schedule Published'), findsOneWidget);
        expect(find.text('Home'), findsOneWidget);
      },
    );
  });
}
