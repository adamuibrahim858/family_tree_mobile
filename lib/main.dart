import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:media_kit/media_kit.dart';

import 'core/config/app_config.dart';
import 'core/database/database.dart';
import 'core/security/secure_token_storage.dart';
import 'screens/auth/auth_screen.dart';
import 'screens/chats/chats_screen.dart';
import 'screens/documentaries/documentaries_screen.dart';
import 'screens/events/events_screen.dart';
import 'screens/galleries/galleries_screen.dart';
import 'screens/histories/histories_screen.dart';
import 'screens/home/home_screen.dart';
import 'screens/notifications/notifications_screen.dart';
import 'screens/persons/persons_screen.dart';
import 'screens/profile/profile_screen.dart';
import 'screens/tree/relationship_merge_screen.dart';
import 'screens/tree/tree_screen.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  MediaKit.ensureInitialized();
  try {
    await dotenv.load(fileName: '.env');
  } catch (e) {
    debugPrint('Could not load .env file: $e');
  }

  if (AppConfig.enableDemoData) {
    await AppDatabase.instance.ensureSeeded();
  }

  final token = await SecureTokenStorage.instance.readToken();
  final bool requireLogin =
      !AppConfig.enableDemoData && (token == null || token.trim().isEmpty);

  runApp(
    SalmanFamilyApp(initialRoute: requireLogin ? '/auth' : '/home'),
  );
}

class SalmanFamilyApp extends StatelessWidget {
  final String initialRoute;

  const SalmanFamilyApp({
    super.key,
    this.initialRoute = '/home',
  });

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Salman Family',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF2D6A4F),
          primary: const Color(0xFF2D6A4F),
          surface: const Color(0xFFFAFCFA),
        ),
        useMaterial3: true,
        scaffoldBackgroundColor: const Color(0xFFFAFCFA),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFFFAFCFA),
          elevation: 0,
          scrolledUnderElevation: 0,
        ),
      ),
      initialRoute: initialRoute,
      routes: {
        '/auth': (context) => const AuthScreen(),
        '/home': (context) => const HomeScreen(),
        '/profile': (context) => const ProfileScreen(),
        '/persons': (context) => const PersonsScreen(),
        '/histories': (context) => const HistoriesScreen(),
        '/documentaries': (context) => const DocumentariesScreen(),
        '/events': (context) => const EventsScreen(),
        '/galleries': (context) => const GalleriesScreen(),
        '/chats': (context) => const ChatsScreen(),
        '/tree': (context) => const TreeScreen(),
        '/merge': (context) => const RelationshipMergeScreen(),
        '/notifications': (context) => const NotificationsScreen(),
      },
    );
  }
}
