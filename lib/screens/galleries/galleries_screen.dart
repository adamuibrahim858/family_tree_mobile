import 'package:flutter/material.dart';

import 'package:family_tree_mobile/features/galleries/models/gallery.dart';
import 'package:family_tree_mobile/features/galleries/repositories/gallery_repository.dart';
import 'package:family_tree_mobile/widgets/galleries/gallery_card.dart';
import 'package:family_tree_mobile/widgets/galleries/gallery_empty_state.dart';
import 'package:family_tree_mobile/widgets/galleries/gallery_sync_indicator.dart';
import 'package:family_tree_mobile/widgets/home_bottom_navigation.dart';

class GalleriesScreen extends StatefulWidget {
  final GalleryRepository? repository;

  const GalleriesScreen({
    super.key,
    this.repository,
  });

  @override
  State<GalleriesScreen> createState() => _GalleriesScreenState();
}

class _GalleriesScreenState extends State<GalleriesScreen> {
  late final GalleryRepository _repository;

  List<Gallery> _galleries = [];
  DateTime? _lastSyncedAt;
  bool _isLoadingLocal = true;
  bool _isSyncing = false;

  @override
  void initState() {
    super.initState();
    _repository = widget.repository ?? GalleryRepository();
    _loadGalleriesFromDatabase();
  }

  /// Loads cached galleries directly from the local SQLite database.
  /// NO automatic API requests are triggered here.
  Future<void> _loadGalleriesFromDatabase() async {
    setState(() {
      _isLoadingLocal = true;
    });

    try {
      final galleries = await _repository.getGalleries();
      final lastSync = await _repository.getLastSyncedAt();
      if (mounted) {
        setState(() {
          _galleries = galleries;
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

  /// Manual synchronization triggered ONLY when the user taps the refresh button or pull-to-refresh.
  Future<void> _handleManualSync() async {
    if (_isSyncing) return;

    setState(() {
      _isSyncing = true;
    });

    try {
      await _repository.syncGalleries();
      final updatedGalleries = await _repository.getGalleries();
      final updatedLastSync = await _repository.getLastSyncedAt();

      if (mounted) {
        setState(() {
          _galleries = updatedGalleries;
          _lastSyncedAt = updatedLastSync;
          _isSyncing = false;
        });

        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Galleries synchronized successfully.'),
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

        // Non-blocking error notice - keeps cached galleries visible
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Row(
              children: [
                const Icon(Icons.cloud_off_outlined, color: Colors.white, size: 20),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    'Unable to sync galleries. Showing saved galleries.',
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
          'Galleries',
          style: TextStyle(
            color: Color(0xFF1B4332),
            fontWeight: FontWeight.bold,
          ),
        ),
        actions: [
          IconButton(
            key: const Key('galleries_sync_button'),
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
            tooltip: 'Sync Galleries',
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
                child: CustomScrollView(
                  physics: const AlwaysScrollableScrollPhysics(
                    parent: BouncingScrollPhysics(),
                  ),
                  slivers: [
                    // Sync metadata indicator bar
                    SliverToBoxAdapter(
                      child: Padding(
                        padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
                        child: GallerySyncIndicator(
                          lastSyncedAt: _lastSyncedAt,
                          isSyncing: _isSyncing,
                        ),
                      ),
                    ),

                    if (_galleries.isEmpty)
                      SliverFillRemaining(
                        hasScrollBody: false,
                        child: GalleryEmptyState(
                          onRefresh: _handleManualSync,
                          isSyncing: _isSyncing,
                        ),
                      )
                    else
                      SliverPadding(
                        padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
                        sliver: SliverGrid(
                          delegate: SliverChildBuilderDelegate(
                            (context, index) =>
                                GalleryCard(gallery: _galleries[index]),
                            childCount: _galleries.length,
                          ),
                          gridDelegate:
                              const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 2,
                            crossAxisSpacing: 12,
                            mainAxisSpacing: 12,
                            childAspectRatio: 0.78,
                          ),
                        ),
                      ),
                  ],
                ),
              ),
      ),
    );
  }
}
