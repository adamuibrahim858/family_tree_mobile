import 'package:flutter/material.dart';

class DocumentarySyncIndicator extends StatelessWidget {
  final DateTime? lastSyncedAt;
  final bool isSyncing;

  const DocumentarySyncIndicator({
    super.key,
    this.lastSyncedAt,
    this.isSyncing = false,
  });

  String _formatSyncTime(DateTime? time) {
    if (time == null) return 'Not synced yet';
    final now = DateTime.now();
    final diff = now.difference(time);
    if (diff.inSeconds < 60) return 'Synced just now';
    if (diff.inMinutes < 60) return 'Synced ${diff.inMinutes}m ago';
    if (diff.inHours < 24) return 'Synced ${diff.inHours}h ago';
    return 'Synced ${diff.inDays}d ago';
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: isSyncing ? const Color(0xFFE8F5E9) : const Color(0xFFF4F7F5),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(
          color: isSyncing
              ? const Color(0xFF2D6A4F).withValues(alpha: 0.3)
              : const Color(0xFFE0E8E3),
          width: 1,
        ),
      ),
      child: Row(
        children: [
          Icon(
            isSyncing ? Icons.sync : Icons.cloud_done_outlined,
            size: 16,
            color: const Color(0xFF2D6A4F),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              isSyncing
                  ? 'Syncing documentaries...'
                  : _formatSyncTime(lastSyncedAt),
              style: const TextStyle(
                fontSize: 12,
                color: Color(0xFF2D6A4F),
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
