import 'package:flutter/material.dart';

import 'package:family_tree_mobile/features/events/models/event.dart';
import 'package:family_tree_mobile/features/events/repositories/event_repository.dart';
import 'package:family_tree_mobile/widgets/events/event_card.dart';
import 'package:family_tree_mobile/widgets/events/event_empty_state.dart';
import 'package:family_tree_mobile/widgets/events/event_sync_indicator.dart';
import 'package:family_tree_mobile/widgets/home_bottom_navigation.dart';

class EventsScreen extends StatefulWidget {
  final EventRepository? repository;

  const EventsScreen({
    super.key,
    this.repository,
  });

  @override
  State<EventsScreen> createState() => _EventsScreenState();
}

class _EventsScreenState extends State<EventsScreen> {
  late final EventRepository _repository;

  List<Event> _events = [];
  DateTime? _lastSyncedAt;
  bool _isLoadingLocal = true;
  bool _isSyncing = false;

  @override
  void initState() {
    super.initState();
    _repository = widget.repository ?? EventRepository();
    _loadEventsFromDatabase();
  }

  /// Loads cached events directly from the local SQLite database.
  /// NO automatic API requests are triggered here.
  Future<void> _loadEventsFromDatabase() async {
    setState(() {
      _isLoadingLocal = true;
    });

    try {
      final events = await _repository.getEvents();
      final lastSync = await _repository.getLastSyncedAt();
      if (mounted) {
        setState(() {
          _events = events;
          _lastSyncedAt = lastSync;
          _isLoadingLocal = false;
        });
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          _isLoadingLocal = false;
        });
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Error loading local data: $e'),
            backgroundColor: Colors.red[700],
          ),
        );
      }
    }
  }

  Future<void> _handleRsvp(int eventId, String status) async {
    try {
      await _repository.rsvpEvent(eventId, status);
      final updated = await _repository.getEvents();
      if (mounted) {
        setState(() => _events = updated);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('RSVP updated to $status.'),
            backgroundColor: const Color(0xFF2D6A4F),
            duration: const Duration(seconds: 2),
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(e.toString()),
            backgroundColor: Colors.red[700],
          ),
        );
      }
    }
  }

  /// Manual synchronization triggered ONLY when the user taps the refresh button.
  Future<void> _handleManualSync() async {
    if (_isSyncing) return;

    setState(() {
      _isSyncing = true;
    });

    try {
      await _repository.syncEvents();
      final updatedEvents = await _repository.getEvents();
      final updatedLastSync = await _repository.getLastSyncedAt();

      if (mounted) {
        setState(() {
          _events = updatedEvents;
          _lastSyncedAt = updatedLastSync;
          _isSyncing = false;
        });

        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Events synchronized successfully.'),
            backgroundColor: Color(0xFF2D6A4F),
            duration: Duration(seconds: 2),
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          _isSyncing = false;
        });

        // Non-blocking error notice - keeps cached events visible
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Row(
              children: [
                const Icon(Icons.cloud_off_outlined, color: Colors.white, size: 20),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    'Unable to sync events. Showing saved events.',
                    style: const TextStyle(fontSize: 13),
                  ),
                ),
              ],
            ),
            backgroundColor: Colors.grey[850],
            duration: const Duration(seconds: 4),
            action: SnackBarAction(
              label: 'Retry',
              textColor: const Color(0xFF81C784),
              onPressed: _handleManualSync,
            ),
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFAFCFA),
      appBar: AppBar(
        title: const Text(
          'Events',
          style: TextStyle(
            color: Color(0xFF1B4332),
            fontWeight: FontWeight.bold,
          ),
        ),
        actions: [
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
            tooltip: 'Sync Events',
            onPressed: _isSyncing ? null : _handleManualSync,
          ),
          const SizedBox(width: 8),
        ],
      ),
      bottomNavigationBar: const HomeBottomNavigation(selectedIndex: -1),
      body: SafeArea(
        child: _isLoadingLocal
            ? const Center(
                child: CircularProgressIndicator(
                  color: Color(0xFF2D6A4F),
                ),
              )
            : RefreshIndicator(
                color: const Color(0xFF2D6A4F),
                onRefresh: _handleManualSync,
                child: ListView(
                  physics: const AlwaysScrollableScrollPhysics(
                    parent: BouncingScrollPhysics(),
                  ),
                  padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
                  children: [
                    // Sync metadata indicator bar
                    EventSyncIndicator(
                      lastSyncedAt: _lastSyncedAt,
                      isSyncing: _isSyncing,
                    ),

                    if (_events.isEmpty)
                      SizedBox(
                        height: MediaQuery.of(context).size.height * 0.6,
                        child: EventEmptyState(
                          onRefresh: _handleManualSync,
                          isSyncing: _isSyncing,
                        ),
                      )
                    else
                      ..._events.map(
                        (event) => EventCard(
                          event: event,
                          onRsvp: (status) => _handleRsvp(event.id, status),
                        ),
                      ),
                  ],
                ),
              ),
      ),
    );
  }
}
