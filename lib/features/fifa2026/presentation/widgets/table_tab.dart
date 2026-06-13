import 'package:flutter/material.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../shared/widgets/cached_image.dart';
import '../../../../shared/widgets/empty_state.dart';
import '../../domain/entities/fifa_group.dart';
import '../providers/fifa2026_provider.dart';

class TableTab extends StatelessWidget {
  final Fifa2026Provider provider;

  const TableTab({super.key, required this.provider});

  @override
  Widget build(BuildContext context) {
    final groups = provider.groups;
    if (groups.isEmpty) {
      return const EmptyState(message: 'Group tables not available yet');
    }

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: groups.length,
      itemBuilder: (context, index) {
        return _buildGroupTable(groups[index]);
      },
    );
  }

  Widget _buildGroupTable(FifaGroup group) {
    return Container(
      margin: const EdgeInsets.only(bottom: 20),
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: AppColors.fifaBlue.withOpacity(0.2),
              borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
            ),
            child: Text(
              'Group ${group.letter}',
              style: const TextStyle(
                color: AppColors.fifaGold,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          _buildTableHeader(),
          ...group.teams.asMap().entries.map((entry) {
            final index = entry.key;
            final team = entry.value;
            return _buildTeamRow(team, index);
          }),
        ],
      ),
    );
  }

  Widget _buildTableHeader() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: BoxDecoration(
        color: AppColors.surface.withOpacity(0.5),
        border: Border(
          bottom: BorderSide(color: AppColors.surfaceLight.withOpacity(0.5)),
        ),
      ),
      child: const Row(
        children: [
          SizedBox(width: 30, child: Text('#', style: TextStyle(color: AppColors.textMuted, fontSize: 11))),
          Expanded(child: Text('Team', style: TextStyle(color: AppColors.textMuted, fontSize: 11))),
          SizedBox(width: 30, child: Text('P', style: TextStyle(color: AppColors.textMuted, fontSize: 11))),
          SizedBox(width: 30, child: Text('GD', style: TextStyle(color: AppColors.textMuted, fontSize: 11))),
          SizedBox(width: 35, child: Text('Pts', style: TextStyle(color: AppColors.textMuted, fontSize: 11, fontWeight: FontWeight.w600))),
        ],
      ),
    );
  }

  Widget _buildTeamRow(GroupTeam team, int index) {
    Color? bgColor;
    if (index < 2) bgColor = AppColors.primary.withOpacity(0.05);

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: BoxDecoration(
        color: bgColor,
        border: Border(
          bottom: BorderSide(color: AppColors.surfaceLight.withOpacity(0.3)),
        ),
      ),
      child: Row(
        children: [
          SizedBox(
            width: 30,
            child: Text(
              '${team.position}',
              style: TextStyle(
                color: index < 2 ? AppColors.primary : AppColors.textSecondary,
                fontWeight: index < 2 ? FontWeight.w700 : FontWeight.w500,
                fontSize: 14,
              ),
            ),
          ),
          Expanded(
            child: Row(
              children: [
                CachedTeamLogo(url: team.logo, size: 24),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    team.name,
                    style: const TextStyle(
                      color: AppColors.textPrimary,
                      fontSize: 13,
                      fontWeight: FontWeight.w500,
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
          ),
          SizedBox(
            width: 30,
            child: Text(
              '${team.played}',
              style: const TextStyle(color: AppColors.textSecondary, fontSize: 12),
            ),
          ),
          SizedBox(
            width: 30,
            child: Text(
              '${team.goalDifference > 0 ? '+' : ''}${team.goalDifference}',
              style: TextStyle(
                color: team.goalDifference >= 0 ? AppColors.win : AppColors.loss,
                fontSize: 12,
              ),
            ),
          ),
          SizedBox(
            width: 35,
            child: Text(
              '${team.points}',
              style: const TextStyle(
                color: AppColors.textPrimary,
                fontWeight: FontWeight.bold,
                fontSize: 14,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
