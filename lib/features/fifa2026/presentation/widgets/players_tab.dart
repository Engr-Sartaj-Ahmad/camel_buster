import 'package:flutter/material.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../shared/widgets/cached_image.dart';
import '../../../../shared/widgets/empty_state.dart';
import '../../domain/entities/fifa_player.dart';
import '../providers/fifa2026_provider.dart';

class PlayersTab extends StatelessWidget {
  final Fifa2026Provider provider;

  const PlayersTab({super.key, required this.provider});

  @override
  Widget build(BuildContext context) {
    final scorers = provider.topScorers;
    if (scorers.isEmpty) {
      return const EmptyState(message: 'Player data will be available once tournament starts');
    }

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: scorers.length,
      itemBuilder: (context, index) {
        return _buildPlayerCard(scorers[index], index + 1);
      },
    );
  }

  Widget _buildPlayerCard(FifaPlayer player, int rank) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: rank <= 3
                    ? [AppColors.fifaGold.withOpacity(0.3), AppColors.fifaGold.withOpacity(0.1)]
                    : [AppColors.surfaceLight, AppColors.surfaceLight],
              ),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Center(
              child: Text(
                '$rank',
                style: TextStyle(
                  color: rank <= 3 ? AppColors.fifaGold : AppColors.textSecondary,
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
            ),
          ),
          const SizedBox(width: 12),
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: AppColors.surfaceLight,
              borderRadius: BorderRadius.circular(24),
            ),
            child: player.photo != null
                ? ClipOval(
                    child: Image.network(
                      player.photo!,
                      width: 48,
                      height: 48,
                      fit: BoxFit.cover,
                      errorBuilder: (_, __, ___) => const Icon(Icons.person, color: AppColors.textMuted),
                    ),
                  )
                : const Icon(Icons.person, color: AppColors.textMuted),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  player.name,
                  style: const TextStyle(
                    color: AppColors.textPrimary,
                    fontWeight: FontWeight.w600,
                    fontSize: 15,
                  ),
                ),
                const SizedBox(height: 2),
                Row(
                  children: [
                    CachedTeamLogo(url: player.teamLogo, size: 16),
                    const SizedBox(width: 6),
                    Text(
                      player.team,
                      style: const TextStyle(
                        color: AppColors.textMuted,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                '${player.goals}',
                style: const TextStyle(
                  color: AppColors.fifaGold,
                  fontWeight: FontWeight.bold,
                  fontSize: 24,
                ),
              ),
              const Text(
                'Goals',
                style: TextStyle(
                  color: AppColors.textMuted,
                  fontSize: 10,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
