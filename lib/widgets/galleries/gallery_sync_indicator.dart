import 'package:flutter/material.dart';

class GallerySyncIndicator extends StatelessWidget {
  final DateTime? lastSyncedAt;
  final bool isSyncing;

  const GallerySyncIndicator({
    super.key,
    this.lastSyncedAt,
    this.isSyncing = false,
  });

  @override
  Widget build(BuildContext context) {
    final syncText = _getSyncText(lastSyncedAt);

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: isSyncing
            ? const Color(0xFF2D6A4F).withValues(alpha: 0.08)
            : const Color(0xFFF4F7F5),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: isSyncing
              ? const Color(0xFF2D6A4F).withValues(alpha: 0.2)
              : const Color(0xFFE8EFEA),
        ),
      ),
      child: Row(
        children: [
          Icon(
            isSyncing ? Icons.sync_rounded : Icons.cloud_done_outlined,
            size: 16,
            color: const Color(0xFF2D6A4F),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              isSyncing ? 'Synchronizing galleries from server...' : syncText,
              style: TextStyle(
                fontSize: 13,
                fontWeight: isSyncing ? FontWeight.w600 : FontWeight.normal,
                color: const Color(0xFF1B4332),
              ),
            ),
          ),
          if (isSyncing)
            const SizedBox(
              width: 14,
              height: 14,
              child: CircularProgressIndicator(
                strokeWidth: 2,
                color: Color(0xFF2D6A4F),
              ),
            ),
        ],
      ),
    );
  }

  String _getSyncText(DateTime? syncTime) {
    if (syncTime == null) return 'Not synced yet';

    final now = DateTime.now();
    final difference = now.difference(syncTime);

    if (difference.inSeconds < 60) {
      return 'Last synced: Just now';
    } else if (difference.inMinutes < 60) {
      return 'Last synced: ${difference.inMinutes}m ago';
    } else if (syncTime.year == now.year &&
        syncTime.month == now.month &&
        syncTime.day == now.day) {
      return 'Last synced: Today, ${_formatTime(syncTime)}';
    } else {
      return 'Last synced: ${_formatDate(syncTime)}, ${_formatTime(syncTime)}';
    }
  }

  static String _formatDate(DateTime date) {
    const months = [
      'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
      'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'
    ];
    final day = date.day.toString().padLeft(2, '0');
    final month = months[date.month - 1];
    return '$day $month ${date.year}';
  }

  static String _formatTime(DateTime date) {
    final hour = date.hour == 0 ? 12 : (date.hour > 12 ? date.hour - 12 : date.hour);
    final period = date.hour >= 12 ? 'PM' : 'AM';
    final minute = date.minute.toString().padLeft(2, '0');
    return '$hour:$minute $period';
  }
}
