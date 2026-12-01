import 'package:flutter/material.dart';
import 'package:family_tree_mobile/core/data/prototype_data.dart';
import 'package:family_tree_mobile/widgets/home_bottom_navigation.dart';

class NotificationsScreen extends StatefulWidget {
  const NotificationsScreen({super.key});

  @override
  State<NotificationsScreen> createState() => _NotificationsScreenState();
}

class _NotificationsScreenState extends State<NotificationsScreen> {
  late List<FamilyNotificationItem> _items;

  @override
  void initState() {
    super.initState();
    _items = List.of(PrototypeData.notifications);
  }

  void _markAllRead() {
    setState(() {
      _items = _items.map((item) => item.copyWith(isRead: true)).toList();
    });
  }

  IconData _categoryIcon(String category) {
    switch (category) {
      case 'event':
        return Icons.calendar_today_outlined;
      case 'documentary':
        return Icons.movie_creation_outlined;
      case 'gallery':
        return Icons.photo_library_outlined;
      case 'person':
        return Icons.people_outline_rounded;
      default:
        return Icons.notifications_none_rounded;
    }
  }

  @override
  Widget build(BuildContext context) {
    final unreadCount = _items.where((n) => !n.isRead).length;

    return Scaffold(
      backgroundColor: const Color(0xFFFAFCFA),
      appBar: AppBar(
        title: const Text(
          'Notifications',
          style: TextStyle(
            color: Color(0xFF1B4332),
            fontWeight: FontWeight.bold,
          ),
        ),
        actions: [
          if (unreadCount > 0)
            TextButton(
              onPressed: _markAllRead,
              child: const Text(
                'Mark all read',
                style: TextStyle(
                  color: Color(0xFF2D6A4F),
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
        ],
      ),
      bottomNavigationBar: const HomeBottomNavigation(selectedIndex: -1),
      body: ListView.separated(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
        itemCount: _items.length,
        separatorBuilder: (_, _) => const SizedBox(height: 10),
        itemBuilder: (context, index) {
          final item = _items[index];
          return Card(
            elevation: 0,
            color: item.isRead ? Colors.white : const Color(0xFFEDF7F2),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
              side: BorderSide(
                color: item.isRead
                    ? const Color(0xFFEBF0EC)
                    : const Color(0xFFB7E4C7),
              ),
            ),
            child: ListTile(
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 14,
                vertical: 8,
              ),
              onTap: () {
                setState(() {
                  _items[index] = item.copyWith(isRead: true);
                });
              },
              leading: CircleAvatar(
                backgroundColor: Colors.white,
                child: Icon(
                  _categoryIcon(item.category),
                  color: const Color(0xFF2D6A4F),
                  size: 20,
                ),
              ),
              title: Row(
                children: [
                  Expanded(
                    child: Text(
                      item.title,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 14,
                        color: Color(0xFF1B4332),
                      ),
                    ),
                  ),
                  Text(
                    item.timeAgo,
                    style: TextStyle(fontSize: 11, color: Colors.grey[600]),
                  ),
                ],
              ),
              subtitle: Padding(
                padding: const EdgeInsets.only(top: 4),
                child: Text(
                  item.body,
                  style: TextStyle(
                    fontSize: 13,
                    color: Colors.grey[800],
                    height: 1.35,
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
