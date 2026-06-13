import 'package:flutter/material.dart';
import '../../../../core/constants/app_colors.dart';
import '../../domain/entities/lineup.dart';

class LineupWidget extends StatelessWidget {
  final List<Lineup> lineups;

  const LineupWidget({super.key, required this.lineups});

  @override
  Widget build(BuildContext context) {
    if (lineups.isEmpty) {
      return const Center(
        child: Text(
          'Lineups not available yet',
          style: TextStyle(color: AppColors.textMuted),
        ),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: lineups.length,
      itemBuilder: (context, index) {
        final lineup = lineups[index];
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildTeamHeader(lineup),
            const SizedBox(height: 12),
            _buildFormation(lineup.formation),
            const SizedBox(height: 16),
            _buildPlayerList('Starting XI', lineup.startingXI),
            const SizedBox(height: 16),
            _buildPlayerList('Substitutes', lineup.substitutes),
            if (index < lineups.length - 1) const Divider(height: 32, color: AppColors.surfaceLight),
          ],
        );
      },
    );
  }

  Widget _buildTeamHeader(Lineup lineup) {
    return Row(
      children: [
        Text(
          lineup.team,
          style: const TextStyle(
            color: AppColors.textPrimary,
            fontSize: 18,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(width: 12),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
          decoration: BoxDecoration(
            color: AppColors.primary.withOpacity(0.15),
            borderRadius: BorderRadius.circular(6),
          ),
          child: Text(
            lineup.formation,
            style: const TextStyle(
              color: AppColors.primary,
              fontWeight: FontWeight.w600,
              fontSize: 13,
            ),
          ),
        ),
        if (lineup.coach != null) ...[
          const Spacer(),
          Text(
            'Coach: ${lineup.coach}',
            style: const TextStyle(color: AppColors.textMuted, fontSize: 12),
          ),
        ],
      ],
    );
  }

  Widget _buildFormation(String formation) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.surfaceLight),
      ),
      child: Center(
        child: Text(
          formation,
          style: const TextStyle(
            color: AppColors.primary,
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }

  Widget _buildPlayerList(String title, List<PlayerPosition> players) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(
            color: AppColors.textSecondary,
            fontSize: 14,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 8),
        ...players.map((player) => _buildPlayerRow(player)),
      ],
    );
  }

  Widget _buildPlayerRow(PlayerPosition player) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: [
          Container(
            width: 28,
            height: 28,
            decoration: BoxDecoration(
              color: AppColors.primary.withOpacity(0.15),
              borderRadius: BorderRadius.circular(14),
            ),
            child: Center(
              child: Text(
                player.number?.toString() ?? '-',
                style: const TextStyle(
                  color: AppColors.primary,
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              player.name,
              style: const TextStyle(color: AppColors.textPrimary, fontSize: 14),
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
            decoration: BoxDecoration(
              color: AppColors.surfaceLight,
              borderRadius: BorderRadius.circular(4),
            ),
            child: Text(
              player.position,
              style: const TextStyle(color: AppColors.textMuted, fontSize: 11),
            ),
          ),
        ],
      ),
    );
  }
}
