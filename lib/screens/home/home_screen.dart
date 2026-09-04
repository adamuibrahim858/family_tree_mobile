import 'package:flutter/material.dart';

import '../../widgets/family_summary_card.dart';
import '../../widgets/home_bottom_navigation.dart';
import '../../widgets/home_feature_card.dart';
import '../../widgets/home_header.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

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
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFAFCFA),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 440),
            child: Column(
              children: [
                Expanded(
                  child: SingleChildScrollView(
                    physics: const BouncingScrollPhysics(),
                    padding: const EdgeInsets.fromLTRB(20, 16, 20, 20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        HomeHeader(
                          userName: 'Ibrahim',
                          subtitle: 'Explore your family history',
                          onNotificationTap: () {
                            Navigator.pushNamed(context, '/notifications');
                          },
                        ),
                        const SizedBox(height: 20),
                        FamilySummaryCard(
                          familyName: 'Salman Family',
                          memberDetails: '42 Members • 5 Generations',
                          onTap: () {
                            Navigator.pushNamed(context, '/tree');
                          },
                        ),
                        const SizedBox(height: 18),
                        _buildFeaturesGrid(context),
                      ],
                    ),
                  ),
                ),
                HomeBottomNavigation(
                  selectedIndex: 0,
                  onDestinationSelected: (index) {
                    if (index == 1) {
                      Navigator.pushNamed(context, '/tree');
                    } else if (index == 2) {
                      Navigator.pushNamed(context, '/profile');
                    }
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildFeaturesGrid(BuildContext context) {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: _features.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisSpacing: 14,
        crossAxisSpacing: 14,
        childAspectRatio: 1.15,
      ),
      itemBuilder: (context, index) {
        final feature = _features[index];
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
