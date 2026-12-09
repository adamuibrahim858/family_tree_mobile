import 'package:flutter/material.dart';
import 'package:family_tree_mobile/features/documentaries/models/documentary.dart';
import 'package:family_tree_mobile/features/documentaries/repositories/documentary_repository.dart';
import 'package:family_tree_mobile/screens/documentaries/documentary_detail_screen.dart';
import 'package:family_tree_mobile/screens/documentaries/documentary_form_screen.dart';
import 'package:family_tree_mobile/widgets/documentaries/documentary_card.dart';
import 'package:family_tree_mobile/widgets/documentaries/documentary_empty_state.dart';
import 'package:family_tree_mobile/widgets/documentaries/documentary_sync_indicator.dart';
import 'package:family_tree_mobile/widgets/home_bottom_navigation.dart';

class DocumentariesScreen extends StatefulWidget {
  final DocumentaryRepository? repository;

  const DocumentariesScreen({
    super.key,
    this.repository,
  });

  @override
  State<DocumentariesScreen> createState() => _DocumentariesScreenState();
}

class _DocumentariesScreenState extends State<DocumentariesScreen> {
  late final DocumentaryRepository _repository;

  List<Documentary> _documentaries = [];
  DateTime? _lastSyncedAt;
  bool _isLoadingLocal = true;
  bool _isSyncing = false;

  @override
  void initState() {
    super.initState();
    _repository = widget.repository ?? DocumentaryRepository();
    _loadDocumentariesFromDatabase();
  }

  /// Loads cached documentaries directly from SQLite database.
  /// NO automatic API requests are triggered here (offline first).
  Future<void> _loadDocumentariesFromDatabase() async {
    setState(() {
      _isLoadingLocal = true;
    });

    try {
      final docs = await _repository.getDocumentaries();
      final lastSync = await _repository.getLastSyncedAt();
      if (mounted) {
        setState(() {
          _documentaries = docs;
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

  /// Manual synchronization triggered ONLY when user requests it.
  Future<void> _handleManualSync() async {
    if (_isSyncing) return;

    setState(() {
      _isSyncing = true;
    });

    try {
      await _repository.syncDocumentaries();
      final updatedDocs = await _repository.getDocumentaries();
      final updatedLastSync = await _repository.getLastSyncedAt();

      if (mounted) {
        setState(() {
          _documentaries = updatedDocs;
          _lastSyncedAt = updatedLastSync;
          _isSyncing = false;
        });

        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Documentaries synchronized successfully.'),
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

        // Non-blocking error notice - keeps cached documentaries visible
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: const Row(
              children: [
                Icon(Icons.cloud_off_outlined, color: Colors.white, size: 20),
                SizedBox(width: 10),
                Expanded(
                  child: Text(
                    'Unable to sync documentaries. Showing saved items.',
                    style: TextStyle(fontSize: 13),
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

  Future<void> _openCreateScreen() async {
    final created = await Navigator.of(context).push<Documentary>(
      MaterialPageRoute(
        builder: (_) => DocumentaryFormScreen(repository: _repository),
      ),
    );

    if (created != null && mounted) {
      _loadDocumentariesFromDatabase();
    }
  }

  Future<void> _openDetailScreen(Documentary documentary) async {
    await Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => DocumentaryDetailScreen(
          documentary: documentary,
          repository: _repository,
        ),
      ),
    );

    if (mounted) {
      _loadDocumentariesFromDatabase();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFAFCFA),
      appBar: AppBar(
        title: const Text(
          'Documentaries',
          style: TextStyle(
            color: Color(0xFF1B4332),
            fontWeight: FontWeight.bold,
          ),
        ),
        actions: [
          IconButton(
            key: const Key('documentaries_sync_button'),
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
            tooltip: 'Sync Documentaries',
            onPressed: _isSyncing ? null : _handleManualSync,
          ),
          const SizedBox(width: 8),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _openCreateScreen,
        backgroundColor: const Color(0xFF2D6A4F),
        foregroundColor: Colors.white,
        tooltip: 'Add Documentary',
        child: const Icon(Icons.add),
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
                    // Sync metadata indicator
                    SliverToBoxAdapter(
                      child: Padding(
                        padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
                        child: DocumentarySyncIndicator(
                          lastSyncedAt: _lastSyncedAt,
                          isSyncing: _isSyncing,
                        ),
                      ),
                    ),

                    if (_documentaries.isEmpty)
                      SliverFillRemaining(
                        hasScrollBody: false,
                        child: DocumentaryEmptyState(
                          onRefresh: _handleManualSync,
                          isSyncing: _isSyncing,
                        ),
                      )
                    else
                      SliverPadding(
                        padding: const EdgeInsets.fromLTRB(16, 12, 16, 80),
                        sliver: SliverGrid(
                          delegate: SliverChildBuilderDelegate(
                            (context, index) {
                              final doc = _documentaries[index];
                              return DocumentaryCard(
                                documentary: doc,
                                onTap: () => _openDetailScreen(doc),
                              );
                            },
                            childCount: _documentaries.length,
                          ),
                          gridDelegate:
                              const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 2,
                            crossAxisSpacing: 12,
                            mainAxisSpacing: 12,
                            childAspectRatio: 0.74,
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
