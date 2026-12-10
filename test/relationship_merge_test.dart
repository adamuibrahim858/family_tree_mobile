import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:family_tree_mobile/core/data/prototype_data.dart';
import 'package:family_tree_mobile/core/database/database.dart';
import 'package:family_tree_mobile/features/persons/models/person.dart';
import 'package:family_tree_mobile/features/persons/repositories/person_repository.dart';
import 'package:family_tree_mobile/features/persons/services/family_relationship_resolver.dart';
import 'package:family_tree_mobile/features/persons/services/person_api_service.dart';
import 'package:family_tree_mobile/screens/home/home_screen.dart';
import 'package:family_tree_mobile/screens/persons/persons_screen.dart';
import 'package:family_tree_mobile/screens/tree/relationship_merge_screen.dart';
import 'package:family_tree_mobile/screens/tree/tree_screen.dart';

class _OfflinePersonApiService extends PersonApiService {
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
    return const [];
  }
}

Person _buildPerson({
  required int id,
  String? title,
  required String firstName,
  required String lastName,
  required String gender,
  String? phone,
  String? email,
  int? fatherId,
  int? motherId,
  String maritalStatus = 'single',
}) {
  return Person(
    id: id,
    title: title,
    firstName: firstName,
    lastName: lastName,
    gender: gender,
    phone: phone,
    email: email,
    fatherId: fatherId,
    motherId: motherId,
    maritalStatus: maritalStatus,
    status: 'alive',
  );
}

void main() {
  late AppDatabase db;
  late PersonRepository repository;

  setUpAll(() {
    dotenv.testLoad(fileInput: 'API_BASE_URL=http://127.0.0.1:8000/api');
  });

  setUp(() async {
    db = AppDatabase(NativeDatabase.memory());
    await PrototypeData.seedIfEmpty(db);
    repository = PersonRepository(
      apiService: _OfflinePersonApiService(),
      database: db,
    );
  });

  tearDown(() async {
    await db.close();
  });

  group('FamilyRelationshipResolver - Identity Matching', () {
    final fixtures = [
      _buildPerson(
        id: 1,
        title: 'Dr.',
        firstName: 'Ibrahim',
        lastName: 'Salman',
        gender: 'male',
        phone: '+2348012345678',
        email: 'ibrahim.salman@family.ng',
      ),
      _buildPerson(
        id: 2,
        title: 'Arc.',
        firstName: 'Fatima',
        lastName: 'Salman',
        gender: 'female',
        phone: '+2348098765432',
        email: 'fatima.salman@family.ng',
      ),
    ];

    test('matches by #ID and plain ID', () {
      expect(
        FamilyRelationshipResolver.resolveSingleIdentity(fixtures, '#1')?.id,
        1,
      );
      expect(
        FamilyRelationshipResolver.resolveSingleIdentity(fixtures, '2')?.id,
        2,
      );
    });

    test('matches by normalized phone number formats', () {
      expect(
        FamilyRelationshipResolver.resolveSingleIdentity(
          fixtures,
          '08012345678',
        )?.id,
        1,
      );
      expect(
        FamilyRelationshipResolver.resolveSingleIdentity(
          fixtures,
          '+234 809-876-5432',
        )?.id,
        2,
      );
    });

    test('matches by email and exact/partial name', () {
      expect(
        FamilyRelationshipResolver.resolveSingleIdentity(
          fixtures,
          'FATIMA.SALMAN@FAMILY.NG',
        )?.id,
        2,
      );
      expect(
        FamilyRelationshipResolver.resolveSingleIdentity(
          fixtures,
          'Dr. Ibrahim Salman',
        )?.id,
        1,
      );
      expect(
        FamilyRelationshipResolver.searchMatches(fixtures, 'Salman').length,
        2,
      );
    });

    test('returns empty/null when no identity matches', () {
      expect(
        FamilyRelationshipResolver.searchMatches(fixtures, 'Nonexistent User'),
        isEmpty,
      );
      expect(
        FamilyRelationshipResolver.resolveSingleIdentity(fixtures, '#999'),
        isNull,
      );
    });
  });

  group('FamilyRelationshipResolver - Kinship & Lineage Resolution', () {
    final seeded = PrototypeData.persons;
    Person byId(int id) => seeded.firstWhere((p) => p.id == id);

    test('identifies same person', () {
      final ibrahim = byId(3);
      final result = FamilyRelationshipResolver.resolve(
        seeded,
        ibrahim,
        ibrahim,
      );
      expect(result.isConnected, isTrue);
      expect(result.isSamePerson, isTrue);
      expect(result.aToBLabel, 'Self');
      expect(result.bToALabel, 'Self');
      expect(result.generationDifference, 0);
      expect(result.path, isEmpty);
    });

    test('identifies parent and child', () {
      final salman = byId(1);
      final ibrahim = byId(3);
      final result = FamilyRelationshipResolver.resolve(
        seeded,
        salman,
        ibrahim,
      );
      expect(result.isConnected, isTrue);
      expect(result.isBloodRelation, isTrue);
      expect(result.aToBLabel, 'Father');
      expect(result.bToALabel, 'Son');
      expect(result.generationDifference, 1);
      expect(result.path.length, 1);
      expect(result.path.first.edgeLabel, 'Son');
    });

    test('identifies grandparent and grandchild', () {
      final amina = byId(2);
      final aisha = byId(7);
      final result = FamilyRelationshipResolver.resolve(seeded, amina, aisha);
      expect(result.isBloodRelation, isTrue);
      expect(result.aToBLabel, 'Grandmother');
      expect(result.bToALabel, 'Granddaughter');
      expect(result.generationDifference, 2);
      expect(result.path.length, 2);
    });

    test('identifies great-grandparent and great-grandchild', () {
      final salman = byId(1);
      final zayd = byId(11);
      final result = FamilyRelationshipResolver.resolve(seeded, salman, zayd);
      expect(result.isBloodRelation, isTrue);
      expect(result.aToBLabel, 'Great-Grandfather');
      expect(result.bToALabel, 'Great-Grandson');
      expect(result.generationDifference, 3);
      expect(result.path.length, 3);
    });

    test('identifies full siblings vs half-siblings', () {
      final ibrahim = byId(3);
      final fatima = byId(4);
      final fullSib = FamilyRelationshipResolver.resolve(
        seeded,
        ibrahim,
        fatima,
      );
      expect(fullSib.aToBLabel, 'Brother');
      expect(fullSib.bToALabel, 'Sister');
      expect(fullSib.commonAncestors.length, 2);
      expect(fullSib.generationDifference, 0);

      // Build explicit half-sibling scenario (shared father, different known mothers)
      final father = _buildPerson(
        id: 100,
        firstName: 'Musa',
        lastName: 'Bello',
        gender: 'male',
      );
      final mother1 = _buildPerson(
        id: 101,
        firstName: 'Halima',
        lastName: 'Bello',
        gender: 'female',
      );
      final mother2 = _buildPerson(
        id: 102,
        firstName: 'Khadija',
        lastName: 'Bello',
        gender: 'female',
      );
      final halfBro = _buildPerson(
        id: 103,
        firstName: 'Tahir',
        lastName: 'Bello',
        gender: 'male',
        fatherId: 100,
        motherId: 101,
      );
      final halfSis = _buildPerson(
        id: 104,
        firstName: 'Sadiya',
        lastName: 'Bello',
        gender: 'female',
        fatherId: 100,
        motherId: 102,
      );
      final halfTree = [father, mother1, mother2, halfBro, halfSis];

      final halfSib = FamilyRelationshipResolver.resolve(
        halfTree,
        halfBro,
        halfSis,
      );
      expect(halfSib.isBloodRelation, isTrue);
      expect(halfSib.aToBLabel, 'Half-Brother');
      expect(halfSib.bToALabel, 'Half-Sister');
      expect(halfSib.commonAncestors.map((p) => p.id), [100]);
    });

    test('identifies aunt and niece', () {
      final fatima = byId(4);
      final aisha = byId(7);
      final result = FamilyRelationshipResolver.resolve(seeded, fatima, aisha);
      expect(result.isBloodRelation, isTrue);
      expect(result.aToBLabel, 'Aunt');
      expect(result.bToALabel, 'Niece');
      expect(result.generationDifference, 1);
      expect(result.commonAncestors.length, 2);
      expect(result.path.length, 3);
    });

    test('identifies first cousins and first cousins once removed', () {
      final aisha = byId(7);
      final maryam = byId(9);
      final cousins = FamilyRelationshipResolver.resolve(seeded, aisha, maryam);
      expect(cousins.isBloodRelation, isTrue);
      expect(cousins.aToBLabel, 'First Cousin');
      expect(cousins.bToALabel, 'First Cousin');
      expect(cousins.generationDifference, 0);

      final zayd = byId(11);
      final onceRemoved = FamilyRelationshipResolver.resolve(
        seeded,
        zayd,
        maryam,
      );
      expect(onceRemoved.isBloodRelation, isTrue);
      expect(onceRemoved.aToBLabel, 'First Cousin Once Removed');
      expect(onceRemoved.bToALabel, 'First Cousin Once Removed');
      expect(onceRemoved.generationDifference, 1);
    });

    test('identifies spouses and in-laws via marriage edges', () {
      final ibrahim = byId(3);
      final zainab = byId(6);
      final spouseRes = FamilyRelationshipResolver.resolve(
        seeded,
        zainab,
        ibrahim,
      );
      expect(spouseRes.isConnected, isTrue);
      expect(spouseRes.isBloodRelation, isFalse);
      expect(spouseRes.aToBLabel, 'Wife');
      expect(spouseRes.bToALabel, 'Husband');
      expect(spouseRes.path.length, 1);
      expect(spouseRes.path.first.isMarriageEdge, isTrue);

      final salman = byId(1);
      final inLawParent = FamilyRelationshipResolver.resolve(
        seeded,
        zainab,
        salman,
      );
      expect(inLawParent.isConnected, isTrue);
      expect(inLawParent.isBloodRelation, isFalse);
      expect(inLawParent.aToBLabel, 'Daughter-in-law');
      expect(inLawParent.bToALabel, 'Father-in-law');
      expect(inLawParent.generationDifference, 1);

      final fatima = byId(4);
      final inLawSibling = FamilyRelationshipResolver.resolve(
        seeded,
        zainab,
        fatima,
      );
      expect(inLawSibling.isConnected, isTrue);
      expect(inLawSibling.isBloodRelation, isFalse);
      expect(inLawSibling.aToBLabel, 'Sister-in-law');
      expect(inLawSibling.bToALabel, 'Sister-in-law');
      expect(inLawSibling.generationDifference, 0);
    });

    test('handles unlinked person gracefully', () {
      final stranger = _buildPerson(
        id: 999,
        firstName: 'Guest',
        lastName: 'Visitor',
        gender: 'male',
      );
      final extended = [...seeded, stranger];
      final result = FamilyRelationshipResolver.resolve(
        extended,
        byId(3),
        stranger,
      );
      expect(result.isConnected, isFalse);
      expect(result.aToBLabel, 'Not Linked');
      expect(result.bToALabel, 'Not Linked');
      expect(result.path, isEmpty);
    });
  });

  group('RelationshipMergeScreen Widget Tests', () {
    testWidgets(
      'enters two identities, shows relationship and lineage, and swaps A <-> B',
      (tester) async {
        tester.view.physicalSize = const Size(1080, 2400);
        tester.view.devicePixelRatio = 1.0;
        addTearDown(tester.view.resetPhysicalSize);
        addTearDown(tester.view.resetDevicePixelRatio);

        await tester.pumpWidget(
          MaterialApp(
            home: RelationshipMergeScreen(repository: repository),
          ),
        );
        await tester.pumpAndSettle();

        // Enter Identity A by #ID (#4 -> Arc. Fatima Salman)
        await tester.enterText(find.byKey(const Key('identity_a_input')), '#4');
        await tester.tap(find.byKey(const Key('find_identity_a_button')));
        await tester.pumpAndSettle();

        // Enter Identity B by name (Aisha -> Aisha Salman)
        await tester.enterText(
          find.byKey(const Key('identity_b_input')),
          'Aisha',
        );
        await tester.ensureVisible(
          find.byKey(const Key('find_identity_b_button')),
        );
        await tester.tap(find.byKey(const Key('find_identity_b_button')));
        await tester.pumpAndSettle();

        expect(
          find.byKey(const Key('relationship_result_card')),
          findsOneWidget,
        );
        expect(find.text('Blood Relation'), findsOneWidget);
        expect(
          find.descendant(
            of: find.byKey(const Key('a_to_b_relation_box')),
            matching: find.text('Aunt'),
          ),
          findsOneWidget,
        );
        expect(
          find.descendant(
            of: find.byKey(const Key('b_to_a_relation_box')),
            matching: find.text('Niece'),
          ),
          findsOneWidget,
        );
        expect(find.byKey(const Key('common_ancestors_card')), findsOneWidget);
        expect(find.byKey(const Key('lineage_path_card')), findsOneWidget);

        // Swap A <-> B and verify bidirectional roles swap
        await tester.ensureVisible(
          find.byKey(const Key('swap_identities_button')),
        );
        await tester.tap(find.byKey(const Key('swap_identities_button')));
        await tester.pumpAndSettle();

        expect(
          find.descendant(
            of: find.byKey(const Key('a_to_b_relation_box')),
            matching: find.text('Niece'),
          ),
          findsOneWidget,
        );
        expect(
          find.descendant(
            of: find.byKey(const Key('b_to_a_relation_box')),
            matching: find.text('Aunt'),
          ),
          findsOneWidget,
        );
      },
    );

    testWidgets(
      'picks identities via searchable picker and shows marriage relation',
      (tester) async {
        tester.view.physicalSize = const Size(1080, 2400);
        tester.view.devicePixelRatio = 1.0;
        addTearDown(tester.view.resetPhysicalSize);
        addTearDown(tester.view.resetDevicePixelRatio);

        await tester.pumpWidget(
          MaterialApp(
            home: RelationshipMergeScreen(repository: repository),
          ),
        );
        await tester.pumpAndSettle();

        // Quick-fill Identity A with My Profile (Dr. Ibrahim Salman)
        await tester.tap(find.byKey(const Key('use_my_profile_a_button')));
        await tester.pumpAndSettle();

        // Pick Identity B via modal picker (Zainab -> ID 6)
        await tester.ensureVisible(
          find.byKey(const Key('pick_identity_b_button')),
        );
        await tester.tap(find.byKey(const Key('pick_identity_b_button')));
        await tester.pumpAndSettle();

        await tester.enterText(
          find.byKey(const Key('member_picker_search_input')),
          'Zainab',
        );
        await tester.pumpAndSettle();

        await tester.tap(find.byKey(const Key('picker_member_6')));
        await tester.pumpAndSettle();

        expect(find.text('Related by Marriage'), findsOneWidget);
        expect(
          find.descendant(
            of: find.byKey(const Key('a_to_b_relation_box')),
            matching: find.text('Husband'),
          ),
          findsOneWidget,
        );
        expect(
          find.descendant(
            of: find.byKey(const Key('b_to_a_relation_box')),
            matching: find.text('Wife'),
          ),
          findsOneWidget,
        );
      },
    );

    testWidgets('shows inline error when entered identity does not match', (
      tester,
    ) async {
      await tester.pumpWidget(
        MaterialApp(
          home: RelationshipMergeScreen(repository: repository),
        ),
      );
      await tester.pumpAndSettle();

      await tester.enterText(
        find.byKey(const Key('identity_a_input')),
        'Unknown Ghost Person',
      );
      await tester.tap(find.byKey(const Key('find_identity_a_button')));
      await tester.pumpAndSettle();

      expect(
        find.text('No family member matched "Unknown Ghost Person".'),
        findsOneWidget,
      );
    });

    testWidgets('entry points on Home, Tree, and Persons route to /merge', (
      tester,
    ) async {
      // TreeScreen entry point
      await tester.pumpWidget(
        MaterialApp(
          key: const ValueKey('tree_entry_app'),
          routes: {
            '/': (_) => TreeScreen(repository: repository),
            '/merge': (_) => RelationshipMergeScreen(repository: repository),
          },
        ),
      );
      await tester.pumpAndSettle();
      expect(find.byKey(const Key('tree_merge_button')), findsOneWidget);
      await tester.tap(find.byKey(const Key('tree_merge_button')));
      await tester.pumpAndSettle();
      expect(find.text('Merge & Relate'), findsOneWidget);

      // PersonsScreen entry point
      await tester.pumpWidget(
        MaterialApp(
          key: const ValueKey('persons_entry_app'),
          routes: {
            '/': (_) => PersonsScreen(repository: repository),
            '/merge': (_) => RelationshipMergeScreen(repository: repository),
          },
        ),
      );
      await tester.pumpAndSettle();
      expect(find.byKey(const Key('persons_merge_button')), findsOneWidget);
      await tester.tap(find.byKey(const Key('persons_merge_button')));
      await tester.pumpAndSettle();
      expect(find.text('Merge & Relate'), findsOneWidget);

      // HomeScreen entry point
      await tester.pumpWidget(
        MaterialApp(
          key: const ValueKey('home_entry_app'),
          routes: {
            '/': (_) => HomeScreen(repository: repository),
            '/merge': (_) => RelationshipMergeScreen(repository: repository),
          },
        ),
      );
      await tester.pumpAndSettle();
      await tester.scrollUntilVisible(
        find.text('Merge & Relate'),
        200,
        scrollable: find.byType(Scrollable).first,
      );
      expect(find.text('Merge & Relate'), findsOneWidget);
    });
  });
}
