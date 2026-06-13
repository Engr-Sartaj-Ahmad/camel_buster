import 'package:flutter/material.dart';
import '../../../../core/constants/app_colors.dart';
import '../../domain/entities/match_event.dart';

class EventsTimeline extends StatelessWidget {
  final List<MatchEvent> events;
  final bool compact;

  const EventsTimeline({
    super.key,
    required this.events,
    this.compact = false,
  });

  @override
  Widget build(BuildContext context) {
    if (events.isEmpty) {
      return const Center(
        child: Text(
          'No events yet',
          style: TextStyle(color: AppColors.textMuted),
        ),
      );
    }

    return ListView.builder(
      shrinkWrap: compact,
      physics: compact ? const NeverScrollableScrollPhysics() : null,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      itemCount: events.length,
      itemBuilder: (context, index) {
        final event = events[index];
        return _buildEventItem(event, index == events.length - 1);
      },
    );
  }

  Widget _buildEventItem(MatchEvent event, bool isLast) {
    final icon = _getEventIcon(event.type, event.detail);
    final color = _getEventColor(event.type, event.detail);

    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 50,
            child: Text(
              "${event.time ?? 0}'",
              style: const TextStyle(
                color: AppColors.textPrimary,
                fontWeight: FontWeight.w600,
                fontSize: 14,
              ),
            ),
          ),
          Column(
            children: [
              Container(
                width: 32,
                height: 32,
                decoration: BoxDecoration(
                  color: color.withOpacity(0.15),
                  shape: BoxShape.circle,
                ),
                child: Icon(icon, size: 16, color: color),
              ),
              if (!isLast)
                Expanded(
                  child: Container(width: 2, color: AppColors.surfaceLight),
                ),
            ],
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(bottom: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    event.detail,
                    style: const TextStyle(
                      color: AppColors.textPrimary,
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  if (event.player != null)
                    Text(
                      event.player!,
                      style: const TextStyle(color: AppColors.textSecondary, fontSize: 13),
                    ),
                  if (event.assist != null)
                    Text(
                      'Assist: ${event.assist}',
                      style: const TextStyle(color: AppColors.textMuted, fontSize: 12),
                    ),
                  Text(
                    event.team,
                    style: const TextStyle(color: AppColors.textMuted, fontSize: 11),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  IconData _getEventIcon(String type, String detail) {
    switch (type.toUpperCase()) {
      case 'GOAL':
        return Icons.sports_soccer;
      case 'CARD':
        if (detail.contains('Yellow')) return Icons.square;
        if (detail.contains('Red')) return Icons.square;
        return Icons.warning;
      case 'SUBST':
        return Icons.swap_horiz;
      case 'VAR':
        return Icons.videocam;
      default:
        return Icons.info_outline;
    }
  }

  Color _getEventColor(String type, String detail) {
    switch (type.toUpperCase()) {
      case 'GOAL':
        return AppColors.primary;
      case 'CARD':
        if (detail.contains('Yellow')) return Colors.yellow;
        if (detail.contains('Red')) return AppColors.loss;
        return Colors.orange;
      case 'SUBST':
        return AppColors.accent;
      case 'VAR':
        return Colors.purple;
      default:
        return AppColors.textMuted;
    }
  }
}
