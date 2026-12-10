import 'package:flutter/material.dart';
import 'package:family_tree_mobile/core/config/app_config.dart';
import 'package:family_tree_mobile/features/dashboard/services/dashboard_api_service.dart';
import 'package:family_tree_mobile/features/persons/repositories/person_repository.dart';

import '../../widgets/family_summary_card.dart';
import '../../widgets/home_bottom_navigation.dart';
import '../../widgets/home_feature_card.dart';
import '../../widgets/home_header.dart';

class HomeScreen extends StatefulWidget {
  final PersonRepository? repository;

  const HomeScreen({super.key, this.repository});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late final PersonRepository _repository;
  String _userName = 'Family Member';
  bool _hasProfile = true;
  int _memberCount = 0;

  static const _features = [
    _FeatureItem(
      title: 'Persons',
      icon: Icons.people_outline_rounded,
      subtitle: 'View and manage family members',
      route: '/persons',
    ),
    _FeatureItem(
      title: 'Histories',
      icon: Icons.menu_book_outlined,
      subtitle: 'Discover family stories and timeline',
      route: '/histories',
    ),
    _FeatureItem(
      title: 'Documentaries',
      icon: Icons.description_outlined,
      subtitle: 'Store and access important documents',
      route: '/documentaries',
    ),
    _FeatureItem(
      title: 'Events',
      icon: Icons.calendar_today_outlined,
      subtitle: 'View upcoming and past family events',
      route: '/events',
    ),
    _FeatureItem(
      title: 'Galleries',
      icon: Icons.image_outlined,
      subtitle: 'Browse family photos and albums',
      route: '/galleries',
    ),
    _FeatureItem(
      title: 'Chats',
      icon: Icons.chat_bubble_outline_rounded,
      subtitle: 'Connect and chat with family',
      route: '/chats',
    ),
    _FeatureItem(
      title: 'Merge & Relate',
      icon: Icons.compare_arrows_rounded,
      subtitle: 'Find how two members are related',
      route: '/merge',
    ),
  ];

  @override
  void initState() {
    super.initState();
    _repository = widget.repository ?? PersonRepository();
    _loadProfile();
  }

  Future<void> _loadProfile() async {
    try {
      final profile = await _repository.getLocalProfile();
      final members = await _repository.getCachedPersons();
      if (mounted) {
        setState(() {
          if (members.isNotEmpty) {
            _memberCount = members.length;
          }
          if (profile != null) {
            _userName = profile.firstName.isNotEmpty ? profile.firstName : 'Family Member';
            _hasProfile = true;
          } else {
            _userName = 'Family Member';
            _hasProfile = false;
          }
        });
      }
      _refreshDashboardStatsSilently();
    } catch (_) {
      if (mounted) {
        setState(() {
          _userName = 'Family Member';
          _hasProfile = false;
        });
      }
    }
  }

  Future<void> _refreshDashboardStatsSilently() async {
    try {
      final stats = await DashboardApiService().fetchStatistics();
      if (mounted && stats.totalPersons > 0) {
        setState(() => _memberCount = stats.totalPersons);
      }
    } catch (_) {
      // Offline fallback keeps local Drift count
    }
  }

  Future<void> _navigateToProfile() async {
    await Navigator.pushNamed(context, '/profile');
    if (mounted) {
      _loadProfile();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFAFCFA),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 440),
            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              padding: const EdgeInsets.fromLTRB(20, 16, 20, 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  HomeHeader(
                    userName: _userName,
                    subtitle: 'Explore your family history',
                    onNotificationTap: () {
                      Navigator.pushNamed(context, '/notifications');
                    },
                  ),
                  if (!_hasProfile) ...[
                    const SizedBox(height: 16),
                    _buildProfileSetupBanner(),
                  ],
                  const SizedBox(height: 20),
                  FamilySummaryCard(
                    familyName: 'Salman Family',
                    memberDetails: '$_memberCount Members • 4 Generations',
                    onTap: () async {
                      await Navigator.pushNamed(context, '/tree');
                      if (mounted) _loadProfile();
                    },
                  ),
                  const SizedBox(height: 18),
                  _buildFeaturesGrid(context),
                ],
              ),
            ),
          ),
        ),
      ),
      bottomNavigationBar: HomeBottomNavigation(
        selectedIndex: 0,
        onDestinationSelected: (index) async {
          if (index == 1) {
            await Navigator.pushNamed(context, '/tree');
            if (mounted) _loadProfile();
          } else if (index == 2) {
            await _navigateToProfile();
          }
        },
      ),
    );
  }

  Widget _buildProfileSetupBanner() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFFEDF7F2),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: const Color(0xFFB7E4C7),
          width: 1.2,
        ),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Icon(
              Icons.person_add_alt_1_rounded,
              color: Color(0xFF2D6A4F),
              size: 24,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Set Up Your Profile',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF1B4332),
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  'Connect with your family records',
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.grey[700],
                  ),
                ),
              ],
            ),
          ),
          TextButton(
            onPressed: _navigateToProfile,
            style: TextButton.styleFrom(
              backgroundColor: const Color(0xFF2D6A4F),
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
            ),
            child: const Text(
              'Get Started',
              style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFeaturesGrid(BuildContext context) {
    final visibleFeatures = AppConfig.enableDemoData
        ? _features
        : _features.where((f) => f.route != '/chats').toList();

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: visibleFeatures.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisSpacing: 14,
        crossAxisSpacing: 14,
        childAspectRatio: 1.15,
      ),
      itemBuilder: (context, index) {
        final feature = visibleFeatures[index];
        return HomeFeatureCard(
          icon: feature.icon,
          title: feature.title,
          subtitle: feature.subtitle,
          onTap: () => Navigator.pushNamed(context, feature.route),
        );
      },
    );
  }
}

class _FeatureItem {
  final String title;
  final IconData icon;
  final String subtitle;
  final String route;

  const _FeatureItem({
    required this.title,
    required this.icon,
    required this.subtitle,
    required this.route,
  });
}
