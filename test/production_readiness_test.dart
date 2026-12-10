import 'dart:typed_data';
import 'package:dio/dio.dart';
import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:family_tree_mobile/core/config/app_config.dart';
import 'package:family_tree_mobile/core/database/database.dart';
import 'package:family_tree_mobile/core/network/api_client.dart';
import 'package:family_tree_mobile/core/security/secure_token_storage.dart';
import 'package:family_tree_mobile/features/auth/services/auth_api_service.dart';
import 'package:family_tree_mobile/features/persons/models/person.dart';
import 'package:family_tree_mobile/features/persons/repositories/person_repository.dart';
import 'package:family_tree_mobile/features/persons/services/person_api_service.dart';
import 'package:family_tree_mobile/screens/home/home_screen.dart';

class _PaginatedPersonApiService extends PersonApiService {
  final int totalItems;
  int pageCalls = 0;

  _PaginatedPersonApiService({required this.totalItems});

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
    pageCalls++;
    final start = (page - 1) * perPage;
    if (start >= totalItems) return const [];
    final end = (start + perPage).clamp(0, totalItems);
    return List.generate(
      end - start,
      (i) => Person(
        id: start + i + 1,
        firstName: 'Member${start + i + 1}',
        lastName: 'Salman',
        gender: (start + i).isEven ? 'male' : 'female',
        maritalStatus: 'single',
        status: 'alive',
      ),
    );
  }
}

void main() {
  late AppDatabase db;

  setUpAll(() {
    dotenv.testLoad(fileInput: 'API_BASE_URL=https://api.salmanfamily.ng/api');
  });

  setUp(() {
    SecureTokenStorage.instance.resetForTesting();
    AppConfig.enableDemoDataOverride = null;
    AppConfig.apiBaseUrlOverride = null;
    db = AppDatabase(NativeDatabase.memory());
  });

  tearDown(() async {
    AppConfig.enableDemoDataOverride = null;
    AppConfig.apiBaseUrlOverride = null;
    SecureTokenStorage.instance.resetForTesting();
    await db.close();
  });

  group('Production Config & Media URL Resolution', () {
    test('resolves relative Laravel storage paths against backend origin', () {
      AppConfig.apiBaseUrlOverride = 'https://api.salmanfamily.ng/api';

      expect(AppConfig.apiOrigin, 'https://api.salmanfamily.ng');
      expect(
        AppConfig.resolveMediaUrl('/storage/galleries/photo.jpg'),
        'https://api.salmanfamily.ng/storage/galleries/photo.jpg',
      );
      expect(
        AppConfig.resolveMediaUrl('passports/ibrahim.jpg'),
        'https://api.salmanfamily.ng/storage/passports/ibrahim.jpg',
      );
      expect(
        AppConfig.resolveMediaUrl('https://cdn.example.com/pic.png'),
        'https://cdn.example.com/pic.png',
      );
      expect(
        AppConfig.resolveMediaUrl('assets/images/logo.png'),
        'assets/images/logo.png',
      );
      expect(AppConfig.resolveMediaUrl(''), isNull);
    });

    test('ensureSeeded skips PrototypeData when enableDemoData is false', () async {
      AppConfig.enableDemoDataOverride = false;
      final prodDb = AppDatabase(NativeDatabase.memory(), true);
      addTearDown(prodDb.close);

      await prodDb.ensureSeeded();
      expect(await prodDb.getAllPersonRows(), isEmpty);
      expect(await prodDb.getLocalProfileRow(), isNull);
    });
  });

  group('Encrypted Token Storage & Auto-Bearer Interceptor', () {
    test('stores token in SecureTokenStorage without plaintext SQLite token and avoids wrong-person binding', () async {
      // Cache an unrelated person first
      await db.savePerson(
        const Person(
          id: 1,
          firstName: 'Unrelated',
          lastName: 'Elder',
          gender: 'male',
          maritalStatus: 'married',
          status: 'alive',
        ),
        DateTime.now(),
      );

      final repo = PersonRepository(database: db);
      final linked = await repo.saveAuthSession(
        const AuthSessionResult(
          userId: 99,
          name: 'New User',
          email: 'new.user@salmanfamily.ng',
          role: 'editor',
          accessToken: 'secure_sanctum_token_123',
          linkedPerson: null,
        ),
      );

      // Must NOT bind unrelated person #1
      expect(linked, isNull);
      expect(await repo.getLocalProfile(), isNull);
      expect(await repo.getLocalProfileToken(), 'secure_sanctum_token_123');

      // Plaintext SQLite token must stay null
      expect((await db.getLocalProfileRow())?.token, isNull);

      await repo.clearAuthToken();
      expect(await repo.getLocalProfileToken(), isNull);
    });

    test('ApiClient interceptor attaches Bearer token automatically', () async {
      await SecureTokenStorage.instance.writeToken('auto_attached_token_xyz');
      final client = ApiClient();

      String? capturedAuthHeader;
      client.dio.interceptors.add(
        InterceptorsWrapper(
          onRequest: (options, handler) {
            capturedAuthHeader = options.headers['Authorization']?.toString();
            handler.resolve(
              Response(
                requestOptions: options,
                statusCode: 200,
                data: {'data': []},
              ),
            );
          },
        ),
      );

      await client.get('persons');
      expect(capturedAuthHeader, 'Bearer auto_attached_token_xyz');
    });

    test('ApiClient clears expired token automatically on 401 response', () async {
      await SecureTokenStorage.instance.writeToken('expired_token_abc');
      final client = ApiClient();
      client.dio.httpClientAdapter = _FixedStatusAdapter(401);

      await expectLater(
        () => client.get('persons'),
        throwsA(isA<DioException>()),
      );
      expect(await SecureTokenStorage.instance.readToken(), isNull);
    });
  });

  group('Multi-Page Sync Pagination & Production UI Gating', () {
    test('syncPersons paginates beyond 100 records without truncating cache', () async {
      final paginatedApi = _PaginatedPersonApiService(totalItems: 125);
      final repo = PersonRepository(apiService: paginatedApi, database: db);

      final synced = await repo.syncPersons(perPage: 100);
      expect(paginatedApi.pageCalls, 2);
      expect(synced.length, 125);
      expect((await repo.getCachedPersons()).length, 125);
    });

    testWidgets('HomeScreen hides static prototype Chats card in production mode', (tester) async {
      AppConfig.enableDemoDataOverride = false;
      final repo = PersonRepository(database: db);

      await tester.pumpWidget(
        MaterialApp(home: HomeScreen(repository: repo)),
      );
      await tester.pumpAndSettle();

      expect(find.text('Chats'), findsNothing);
      expect(find.text('Persons'), findsOneWidget);
      expect(find.text('Merge & Relate'), findsOneWidget);
    });
  });
}

class _FixedStatusAdapter implements HttpClientAdapter {
  final int statusCode;

  _FixedStatusAdapter(this.statusCode);

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    return ResponseBody.fromString(
      '{"message":"Unauthenticated."}',
      statusCode,
      headers: {
        Headers.contentTypeHeader: [Headers.jsonContentType],
      },
    );
  }

  @override
  void close({bool force = false}) {}
}
