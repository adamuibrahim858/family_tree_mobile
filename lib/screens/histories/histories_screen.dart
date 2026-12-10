import 'package:flutter/material.dart';
import 'package:family_tree_mobile/core/config/app_config.dart';
import 'package:family_tree_mobile/core/data/prototype_data.dart';
import 'package:family_tree_mobile/features/histories/models/family_history.dart';
import 'package:family_tree_mobile/features/histories/services/history_api_service.dart';
import 'package:family_tree_mobile/widgets/home_bottom_navigation.dart';

class HistoriesScreen extends StatefulWidget {
  final HistoryApiService? apiService;

  const HistoriesScreen({super.key, this.apiService});

  @override
  State<HistoriesScreen> createState() => _HistoriesScreenState();
}

class _HistoriesScreenState extends State<HistoriesScreen> {
  late final HistoryApiService _apiService;
  late List<FamilyHistory> _entries;
  bool _isSyncing = false;

  @override
  void initState() {
    super.initState();
    _apiService = widget.apiService ?? HistoryApiService();
    _entries = AppConfig.enableDemoData
        ? PrototypeData.histories
            .map(
              (e) => FamilyHistory(
                id: e.id,
                title: e.title,
                content: '${e.subtitle}\n\n${e.description}',
                periodStart: '${e.year}-01-01',
                status: e.category,
              ),
            )
            .toList()
        : <FamilyHistory>[];
    if (!AppConfig.enableDemoData) {
      WidgetsBinding.instance.addPostFrameCallback((_) => _syncHistories());
    }
  }

  Future<void> _syncHistories() async {
    if (_isSyncing) return;
    setState(() => _isSyncing = true);
    try {
      final remote = await _apiService.fetchHistories();
      if (mounted) {
        setState(() {
          if (remote.isNotEmpty) _entries = remote;
          _isSyncing = false;
        });
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Family histories synchronized.'),
            backgroundColor: Color(0xFF2D6A4F),
          ),
        );
      }
    } catch (_) {
      if (mounted) {
        setState(() => _isSyncing = false);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: const Text('Server unavailable. Showing offline histories.'),
            backgroundColor: Colors.grey[850],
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
          'Family Histories',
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
            tooltip: 'Sync Histories',
            onPressed: _isSyncing ? null : _syncHistories,
          ),
          const SizedBox(width: 8),
        ],
      ),
      bottomNavigationBar: const HomeBottomNavigation(selectedIndex: -1),
      body: RefreshIndicator(
        onRefresh: _syncHistories,
        color: const Color(0xFF2D6A4F),
        child: ListView.builder(
          physics: const AlwaysScrollableScrollPhysics(
            parent: BouncingScrollPhysics(),
          ),
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 28),
          itemCount: _entries.length,
          itemBuilder: (context, index) {
            final item = _entries[index];
            final isLast = index == _entries.length - 1;

            return IntrinsicHeight(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  SizedBox(
                    width: 56,
                    child: Column(
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 5,
                          ),
                          decoration: BoxDecoration(
                            color: const Color(0xFF2D6A4F),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Text(
                            item.yearLabel,
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 12,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                        if (!isLast)
                          Expanded(
                            child: Container(
                              width: 2,
                              margin: const EdgeInsets.symmetric(vertical: 4),
                              color: const Color(0xFFD2E8DA),
                            ),
                          ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Container(
                      margin: const EdgeInsets.only(bottom: 16),
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(color: const Color(0xFFEBF0EC)),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withValues(alpha: 0.03),
                            blurRadius: 8,
                            offset: const Offset(0, 3),
                          ),
                        ],
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          if (item.status != null && item.status!.isNotEmpty)
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 8,
                                vertical: 3,
                              ),
                              decoration: BoxDecoration(
                                color: const Color(0xFFEDF7F2),
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Text(
                                item.status!.toUpperCase(),
                                style: const TextStyle(
                                  fontSize: 10,
                                  fontWeight: FontWeight.w600,
                                  color: Color(0xFF2D6A4F),
                                ),
                              ),
                            ),
                          const SizedBox(height: 8),
                          Text(
                            item.title,
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF1B4332),
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            item.content,
                            style: TextStyle(
                              fontSize: 13,
                              color: Colors.grey[700],
                              height: 1.45,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
