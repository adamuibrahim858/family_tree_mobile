import 'package:flutter/material.dart';
import 'package:family_tree_mobile/core/config/app_config.dart';
import 'package:family_tree_mobile/core/data/prototype_data.dart';
import 'package:family_tree_mobile/features/notifications/models/system_notification.dart';
import 'package:family_tree_mobile/features/notifications/services/notification_api_service.dart';
import 'package:family_tree_mobile/features/persons/repositories/person_repository.dart';
import 'package:family_tree_mobile/widgets/home_bottom_navigation.dart';

class NotificationsScreen extends StatefulWidget {
  final NotificationApiService? apiService;
  final PersonRepository? personRepository;

  const NotificationsScreen({
    super.key,
    this.apiService,
    this.personRepository,
  });

  @override
  State<NotificationsScreen> createState() => _NotificationsScreenState();
}

class _NotificationsScreenState extends State<NotificationsScreen> {
  late final NotificationApiService _apiService;
  late final PersonRepository _personRepo;
  late List<SystemNotification> _items;
  bool _isSyncing = false;

  @override
  void initState() {
    super.initState();
    _apiService = widget.apiService ?? NotificationApiService();
    _personRepo = widget.personRepository ?? PersonRepository();
    _items = AppConfig.enableDemoData
        ? PrototypeData.notifications
            .asMap()
            .entries
            .map(
              (entry) => SystemNotification(
                id: entry.key + 1,
                title: entry.value.title,
                body: entry.value.body,
                data: {'category': entry.value.category, 'time': entry.value.timeAgo},
                status: entry.value.isRead ? 'read' : 'unread',
              ),
            )
            .toList()
        : <SystemNotification>[];
    if (!AppConfig.enableDemoData) {
      WidgetsBinding.instance.addPostFrameCallback((_) => _syncNotifications());
    }
  }

  Future<void> _syncNotifications() async {
    if (_isSyncing) return;
    setState(() => _isSyncing = true);
    try {
      final token = await _personRepo.getLocalProfileToken();
      final remote = await _apiService.fetchNotifications(token: token);
      if (mounted) {
        setState(() {
          if (remote.isNotEmpty) _items = remote;
          _isSyncing = false;
        });
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Notifications synchronized.'),
            backgroundColor: Color(0xFF2D6A4F),
          ),
        );
      }
    } catch (_) {
      if (mounted) {
        setState(() => _isSyncing = false);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: const Text('Server unavailable. Showing offline notifications.'),
            backgroundColor: Colors.grey[850],
          ),
        );
      }
    }
  }

  Future<void> _markRead(int index) async {
    final item = _items[index];
    setState(() {
      _items[index] = item.copyWith(status: 'read', readAt: DateTime.now());
    });
    final token = await _personRepo.getLocalProfileToken();
    if (token != null && token.isNotEmpty) {
      try {
        await _apiService.markAsRead(item.id, token: token);
      } catch (_) {}
    }
  }

  Future<void> _markAllRead() async {
    for (int i = 0; i < _items.length; i++) {
      if (!_items[i].isRead) {
        await _markRead(i);
      }
    }
  }

  IconData _categoryIcon(SystemNotification item) {
    final cat = item.data?['category']?.toString() ??
        item.data?['type']?.toString() ??
        '';
    switch (cat) {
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

  String _timeLabel(SystemNotification item) {
    final fallback = item.data?['time']?.toString();
    if (fallback != null && fallback.isNotEmpty) return fallback;
    if (item.createdAt == null) return '';
    final diff = DateTime.now().difference(item.createdAt!);
    if (diff.inMinutes < 60) return '${diff.inMinutes}m ago';
    if (diff.inHours < 24) return '${diff.inHours}h ago';
    return '${diff.inDays}d ago';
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
          IconButton(
            icon: _isSyncing
                ? const SizedBox(
                    width: 20,
                    height: 20,
                    child: CircularProgressIndicator(
                      strokeWidth: 2.5,
                      color: Color(0xFF2D6A4F),
                    ),
                  )
                : const Icon(
                    Icons.refresh_outlined,
                    color: Color(0xFF2D6A4F),
                  ),
            tooltip: 'Sync Notifications',
            onPressed: _isSyncing ? null : _syncNotifications,
          ),
        ],
      ),
      bottomNavigationBar: const HomeBottomNavigation(selectedIndex: -1),
      body: RefreshIndicator(
        onRefresh: _syncNotifications,
        color: const Color(0xFF2D6A4F),
        child: ListView.separated(
          physics: const AlwaysScrollableScrollPhysics(
            parent: BouncingScrollPhysics(),
          ),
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
                onTap: () => _markRead(index),
                leading: CircleAvatar(
                  backgroundColor: Colors.white,
                  child: Icon(
                    _categoryIcon(item),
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
                      _timeLabel(item),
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
      ),
    );
  }
}
