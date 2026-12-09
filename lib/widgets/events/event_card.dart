import 'package:flutter/material.dart';

import 'package:family_tree_mobile/features/events/models/event.dart';

class EventCard extends StatelessWidget {
  final Event event;
  final ValueChanged<String>? onRsvp;

  const EventCard({
    super.key,
    required this.event,
    this.onRsvp,
  });

  @override
  Widget build(BuildContext context) {
    final typeDetails = _getEventTypeDetails(event.type);
    final statusDetails = _getEventStatusDetails(event.status);
    final theme = Theme.of(context);

    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.04),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
        border: Border.all(
          color: const Color(0xFFEBF0EC),
          width: 1,
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header Row: Type Badge & Status Badge
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _buildChip(
                  icon: typeDetails.icon,
                  label: typeDetails.label,
                  backgroundColor: typeDetails.color.withValues(alpha: 0.1),
                  textColor: typeDetails.color,
                ),
                _buildChip(
                  label: statusDetails.label,
                  backgroundColor: statusDetails.color.withValues(alpha: 0.12),
                  textColor: statusDetails.color,
                ),
              ],
            ),
            const SizedBox(height: 12),

            // Event Title
            Text(
              event.title,
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
                color: const Color(0xFF1B4332),
                fontSize: 18,
              ),
            ),
            if (event.description != null && event.description!.isNotEmpty) ...[
              const SizedBox(height: 6),
              Text(
                event.description!,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: Colors.grey[700],
                  height: 1.3,
                ),
              ),
            ],
            const SizedBox(height: 14),

            const Divider(height: 1, color: Color(0xFFF0F4F1)),
            const SizedBox(height: 14),

            // Date & Time Row
            Row(
              children: [
                const Icon(
                  Icons.calendar_today_outlined,
                  size: 16,
                  color: Color(0xFF2D6A4F),
                ),
                const SizedBox(width: 8),
                Text(
                  _formatDate(event.startsAt),
                  style: const TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: 14,
                    color: Color(0xFF2D6A4F),
                  ),
                ),
                const SizedBox(width: 16),
                const Icon(
                  Icons.access_time_outlined,
                  size: 16,
                  color: Color(0xFF2D6A4F),
                ),
                const SizedBox(width: 8),
                Text(
                  _formatTime(event.startsAt),
                  style: const TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: 14,
                    color: Color(0xFF2D6A4F),
                  ),
                ),
              ],
            ),

            // Location
            if (event.location != null && event.location!.isNotEmpty) ...[
              const SizedBox(height: 10),
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Icon(
                    Icons.location_on_outlined,
                    size: 16,
                    color: Colors.grey,
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      event.location!,
                      style: TextStyle(
                        fontSize: 13,
                        color: Colors.grey[800],
                      ),
                    ),
                  ),
                ],
              ),
            ],

            // RSVP Summary
            if (event.rsvpSummary != null && event.rsvpSummary!.total > 0) ...[
              const SizedBox(height: 14),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                decoration: BoxDecoration(
                  color: const Color(0xFFF4F7F5),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Row(
                  children: [
                    _buildRsvpStat(
                      label: 'Attending',
                      count: event.rsvpSummary!.attending,
                      color: const Color(0xFF2D6A4F),
                    ),
                    const SizedBox(width: 16),
                    _buildRsvpStat(
                      label: 'Maybe',
                      count: event.rsvpSummary!.maybe,
                      color: Colors.orange[800]!,
                    ),
                    const SizedBox(width: 16),
                    _buildRsvpStat(
                      label: 'Declined',
                      count: event.rsvpSummary!.declined,
                      color: Colors.red[700]!,
                    ),
                  ],
                ),
              ),
            ],
            if (onRsvp != null && event.status.toLowerCase() == 'scheduled') ...[
              const SizedBox(height: 12),
              Row(
                children: [
                  _buildRsvpActionChip(
                    statusKey: 'attending',
                    label: 'Attending',
                    selected: event.userRsvpStatus == 'attending',
                    activeColor: const Color(0xFF2D6A4F),
                  ),
                  const SizedBox(width: 8),
                  _buildRsvpActionChip(
                    statusKey: 'maybe',
                    label: 'Maybe',
                    selected: event.userRsvpStatus == 'maybe',
                    activeColor: Colors.orange[800]!,
                  ),
                  const SizedBox(width: 8),
                  _buildRsvpActionChip(
                    statusKey: 'declined',
                    label: 'Decline',
                    selected: event.userRsvpStatus == 'declined',
                    activeColor: Colors.red[700]!,
                  ),
                ],
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildRsvpActionChip({
    required String statusKey,
    required String label,
    required bool selected,
    required Color activeColor,
  }) {
    return ChoiceChip(
      label: Text(
        label,
        style: TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w600,
          color: selected ? Colors.white : activeColor,
        ),
      ),
      selected: selected,
      selectedColor: activeColor,
      backgroundColor: activeColor.withValues(alpha: 0.08),
      side: BorderSide(color: activeColor.withValues(alpha: 0.3)),
      visualDensity: VisualDensity.compact,
      onSelected: (_) => onRsvp?.call(statusKey),
    );
  }

  Widget _buildChip({
    IconData? icon,
    required String label,
    required Color backgroundColor,
    required Color textColor,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[
            Icon(icon, size: 14, color: textColor),
            const SizedBox(width: 4),
          ],
          Text(
            label,
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: textColor,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildRsvpStat({
    required String label,
    required int count,
    required Color color,
  }) {
    return Row(
      children: [
        Text(
          '$count ',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: color,
            fontSize: 13,
          ),
        ),
        Text(
          label,
          style: TextStyle(
            color: Colors.grey[700],
            fontSize: 12,
          ),
        ),
      ],
    );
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

  _EventTypeDetails _getEventTypeDetails(String type) {
    switch (type.toLowerCase()) {
      case 'reunion':
        return _EventTypeDetails(
          label: 'Reunion',
          icon: Icons.groups_outlined,
          color: const Color(0xFF2D6A4F),
        );
      case 'birth':
        return _EventTypeDetails(
          label: 'Birth',
          icon: Icons.child_care_outlined,
          color: const Color(0xFF8E24AA),
        );
      case 'death':
        return _EventTypeDetails(
          label: 'Death / Memorial',
          icon: Icons.wb_twilight_outlined,
          color: const Color(0xFF546E7A),
        );
      case 'marriage':
        return _EventTypeDetails(
          label: 'Marriage',
          icon: Icons.favorite_outline_rounded,
          color: const Color(0xFFE53935),
        );
      case 'burial':
        return _EventTypeDetails(
          label: 'Burial',
          icon: Icons.church_outlined,
          color: const Color(0xFF37474F),
        );
      case 'anniversary':
        return _EventTypeDetails(
          label: 'Anniversary',
          icon: Icons.cake_outlined,
          color: const Color(0xFFF57C00),
        );
      default:
        return _EventTypeDetails(
          label: 'Event',
          icon: Icons.event_outlined,
          color: const Color(0xFF3F51B5),
        );
    }
  }

  _EventStatusDetails _getEventStatusDetails(String status) {
    switch (status.toLowerCase()) {
      case 'scheduled':
        return _EventStatusDetails(
          label: 'Scheduled',
          color: const Color(0xFF2D6A4F),
        );
      case 'completed':
        return _EventStatusDetails(
          label: 'Completed',
          color: Colors.blueGrey,
        );
      case 'cancelled':
        return _EventStatusDetails(
          label: 'Cancelled',
          color: Colors.red[700]!,
        );
      default:
        return _EventStatusDetails(
          label: status,
          color: Colors.grey,
        );
    }
  }
}

class _EventTypeDetails {
  final String label;
  final IconData icon;
  final Color color;

  _EventTypeDetails({
    required this.label,
    required this.icon,
    required this.color,
  });
}

class _EventStatusDetails {
  final String label;
  final Color color;

  _EventStatusDetails({
    required this.label,
    required this.color,
  });
}
