import 'package:flutter/material.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/router/app_router.dart';
import '../../../../core/utils/date_formatter.dart';
import '../../../../shared/widgets/cached_image.dart';
import '../../../../shared/widgets/empty_state.dart';
import '../../domain/entities/knockout_match.dart';
import '../providers/fifa2026_provider.dart';

class KnockoutsTab extends StatelessWidget {
  final Fifa2026Provider provider;

  const KnockoutsTab({super.key, required this.provider});

  @override
  Widget build(BuildContext context) {
    final knockouts = provider.knockouts;
    if (knockouts.isEmpty) {
      return const EmptyState(
        message: 'Knockout stage begins after group stage',
        icon: Icons.emoji_events,
      );
    }

    // Group by round
    final rounds = <String, List<KnockoutMatch>>{};
    for (final match in knockouts) {
      rounds.putIfAbsent(match.round, () => []).add(match);
    }

    final roundOrder = ['Round of 16', 'Quarter-finals', 'Semi-finals', '3rd Place Final', 'Final'];
    final sortedRounds = roundOrder.where((r) => rounds.containsKey(r)).toList();

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: sortedRounds.length,
      itemBuilder: (context, index) {
        return _buildRoundBracket(context, sortedRounds[index], rounds[sortedRounds[index]]!);
      },
    );
  }

  Widget _buildRoundBracket(BuildContext context, String round, List<KnockoutMatch> matches) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          margin: const EdgeInsets.only(bottom: 12),
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [AppColors.fifaGold.withOpacity(0.2), AppColors.fifaGold.withOpacity(0.05)],
            ),
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: AppColors.fifaGold.withOpacity(0.3)),
          ),
          child: Row(
            children: [
              const Icon(Icons.emoji_events, color: AppColors.fifaGold, size: 18),
              const SizedBox(width: 8),
              Text(
                round,
                style: const TextStyle(
                  color: AppColors.fifaGold,
                  fontWeight: FontWeight.w700,
                  fontSize: 15,
                ),
              ),
            ],
          ),
        ),
        ...matches.map((m) => _buildKnockoutCard(context, m)),
        const SizedBox(height: 20),
      ],
    );
  }

  Widget _buildKnockoutCard(BuildContext context, KnockoutMatch match) {
    final isFinished = match.isFinished;
    final hasWinner = match.winner != null;

    return GestureDetector(
      onTap: () => _navigateToMatch(context, match),
      child: Container(
        margin: const EdgeInsets.only(bottom: 10),
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: AppColors.card,
          borderRadius: BorderRadius.circular(14),
          border: match.isLive
              ? Border.all(color: AppColors.live.withOpacity(0.4))
              : isFinished && hasWinner
                  ? Border.all(color: AppColors.fifaGold.withOpacity(0.2))
                  : null,
        ),
        child: Column(
          children: [
            if (match.date != null)
              Text(
                DateFormatter.formatFullDate(match.date!),
                style: const TextStyle(color: AppColors.textMuted, fontSize: 11),
              ),
            const SizedBox(height: 8),
            Row(
              children: [
                Expanded(
                  child: _buildKnockoutTeam(
                    match.homeTeam ?? 'TBD',
                    match.homeLogo ?? '',
                    match.homeGoals,
                    isWinner: match.winner == match.homeTeam,
                  ),
                ),
                Container(
                  margin: const EdgeInsets.symmetric(horizontal: 12),
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: isFinished
                        ? AppColors.fifaGold.withOpacity(0.15)
                        : AppColors.surfaceLight,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    isFinished && match.homeGoals != null && match.awayGoals != null
                        ? '${match.homeGoals} - ${match.awayGoals}'
                        : 'VS',
                    style: TextStyle(
                      color: isFinished ? AppColors.fifaGold : AppColors.textMuted,
                      fontWeight: FontWeight.bold,
                      fontSize: 18,
                    ),
                  ),
                ),
                Expanded(
                  child: _buildKnockoutTeam(
                    match.awayTeam ?? 'TBD',
                    match.awayLogo ?? '',
                    match.awayGoals,
                    isWinner: match.winner == match.awayTeam,
                    alignRight: true,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildKnockoutTeam(String name, String logo, int? goals, {bool isWinner = false, bool alignRight = false}) {
    return Row(
      mainAxisAlignment: alignRight ? MainAxisAlignment.end : MainAxisAlignment.start,
      children: [
        if (!alignRight) ...[
          CachedTeamLogo(url: logo, size: 32),
          const SizedBox(width: 8),
        ],
        Flexible(
          child: Column(
            crossAxisAlignment: alignRight ? CrossAxisAlignment.end : CrossAxisAlignment.start,
            children: [
              Text(
                name,
                textAlign: alignRight ? TextAlign.right : TextAlign.left,
                style: TextStyle(
                  color: isWinner ? AppColors.fifaGold : AppColors.textPrimary,
                  fontSize: 13,
                  fontWeight: isWinner ? FontWeight.w700 : FontWeight.w500,
                ),
                overflow: TextOverflow.ellipsis,
              ),
              if (isWinner)
                const Text(
                  'WINNER',
                  style: TextStyle(
                    color: AppColors.fifaGold,
                    fontSize: 9,
                    fontWeight: FontWeight.w700,
                  ),
                ),
            ],
          ),
        ),
        if (alignRight) ...[
          const SizedBox(width: 8),
          CachedTeamLogo(url: logo, size: 32),
        ],
      ],
    );
  }

  void _navigateToMatch(BuildContext context, KnockoutMatch match) {
    if (match.homeTeam == null || match.awayTeam == null) return;
    Navigator.pushNamed(
      context,
      AppRouter.matchDetail,
      arguments: {
        'fixtureId': match.fixtureId,
        'homeTeam': match.homeTeam!,
        'awayTeam': match.awayTeam!,
        'leagueName': 'FIFA World Cup 2026',
      },
    );
  }
}
