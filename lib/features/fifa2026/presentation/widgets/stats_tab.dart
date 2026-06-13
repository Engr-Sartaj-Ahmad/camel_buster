import 'package:flutter/material.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../shared/widgets/animated_counter.dart';
import '../../../../shared/widgets/empty_state.dart';
import '../../domain/entities/fifa_player.dart';
import '../providers/fifa2026_provider.dart';

class StatsTab extends StatelessWidget {
  final Fifa2026Provider provider;

  const StatsTab({super.key, required this.provider});

  @override
  Widget build(BuildContext context) {
    final scorers = provider.topScorers;
    final assists = provider.topAssists;

    if (scorers.isEmpty && assists.isEmpty) {
      return const EmptyState(message: 'Statistics will be available once tournament starts');
    }

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        if (scorers.isNotEmpty) ...[
          _buildStatSection('Top Scorers', Icons.sports_soccer, scorers, 'goals'),
          const SizedBox(height: 24),
        ],
        if (assists.isNotEmpty) ...[
          _buildStatSection('Top Assists', Icons.assistant, assists, 'assists'),
          const SizedBox(height: 24),
        ],
        _buildTournamentStats(),
      ],
    );
  }

  Widget _buildStatSection(String title, IconData icon, List<FifaPlayer> players, String statType) {
    final maxStat = players.isNotEmpty
        ? (statType == 'goals' ? players.first.goals : (players.first.assists ?? 0))
        : 1;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(icon, color: AppColors.fifaGold, size: 20),
            const SizedBox(width: 8),
            Text(
              title,
              style: const TextStyle(
                color: AppColors.textPrimary,
                fontSize: 20,
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        ...players.take(10).map((player) {
          final statValue = statType == 'goals' ? player.goals : (player.assists ?? 0);
          final percentage = maxStat > 0 ? statValue / maxStat : 0.0;

          return Container(
            margin: const EdgeInsets.only(bottom: 12),
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: AppColors.card,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Column(
              children: [
                Row(
                  children: [
                    Container(
                      width: 32,
                      height: 32,
                      decoration: BoxDecoration(
                        color: AppColors.surfaceLight,
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Center(
                        child: Text(
                          '${players.indexOf(player) + 1}',
                          style: const TextStyle(
                            color: AppColors.fifaGold,
                            fontWeight: FontWeight.bold,
                            fontSize: 14,
                          ),
                        ),
                      ),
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
                              fontSize: 14,
                            ),
                          ),
                          Text(
                            player.team,
                            style: const TextStyle(
                              color: AppColors.textMuted,
                              fontSize: 12,
                            ),
                          ),
                        ],
                      ),
                    ),
                    AnimatedCounter(
                      value: statValue,
                      style: const TextStyle(
                        color: AppColors.fifaGold,
                        fontWeight: FontWeight.bold,
                        fontSize: 22,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                ClipRRect(
                  borderRadius: BorderRadius.circular(4),
                  child: LinearProgressIndicator(
                    value: percentage,
                    backgroundColor: AppColors.surfaceLight,
                    valueColor: const AlwaysStoppedAnimation<Color>(AppColors.fifaGold),
                    minHeight: 6,
                  ),
                ),
              ],
            ),
          );
        }),
      ],
    );
  }

  Widget _buildTournamentStats() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            AppColors.fifaBlue.withOpacity(0.2),
            AppColors.fifaRed.withOpacity(0.1),
          ],
        ),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.fifaGold.withOpacity(0.2)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(
            children: [
              Icon(Icons.analytics, color: AppColors.fifaGold),
              SizedBox(width: 8),
              Text(
                'Tournament Overview',
                style: TextStyle(
                  color: AppColors.textPrimary,
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          _buildStatRow('Total Matches', '48'),
          _buildStatRow('Teams', '48'),
          _buildStatRow('Groups', '12'),
          _buildStatRow('Host Countries', '3'),
          _buildStatRow('Stadiums', '16'),
        ],
      ),
    );
  }

  Widget _buildStatRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: const TextStyle(color: AppColors.textSecondary, fontSize: 14)),
          Text(
            value,
            style: const TextStyle(
              color: AppColors.fifaGold,
              fontWeight: FontWeight.w700,
              fontSize: 16,
            ),
          ),
        ],
      ),
    );
  }
}
