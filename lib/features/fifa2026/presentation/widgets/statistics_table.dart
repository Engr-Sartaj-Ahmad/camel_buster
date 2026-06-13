import 'package:flutter/material.dart';
import '../../../../core/constants/app_colors.dart';
import '../../domain/entities/match_statistic.dart';

class StatisticsTable extends StatelessWidget {
  final List<MatchStatistic> statistics;

  const StatisticsTable({super.key, required this.statistics});

  @override
  Widget build(BuildContext context) {
    if (statistics.isEmpty) {
      return const Center(
        child: Text(
          'Statistics not available',
          style: TextStyle(color: AppColors.textMuted),
        ),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: statistics.length,
      itemBuilder: (context, index) {
        final stat = statistics[index];
        return _buildStatRow(stat);
      },
    );
  }

  Widget _buildStatRow(MatchStatistic stat) {
    final homeVal = _parseValue(stat.homeValue);
    final awayVal = _parseValue(stat.awayValue);
    final total = homeVal + awayVal;
    final homePercent = total > 0 ? homeVal / total : 0.5;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                stat.homeValue ?? '-',
                style: const TextStyle(
                  color: AppColors.textPrimary,
                  fontWeight: FontWeight.w600,
                  fontSize: 14,
                ),
              ),
              Text(
                stat.type,
                style: const TextStyle(
                  color: AppColors.textMuted,
                  fontSize: 12,
                ),
              ),
              Text(
                stat.awayValue ?? '-',
                style: const TextStyle(
                  color: AppColors.textPrimary,
                  fontWeight: FontWeight.w600,
                  fontSize: 14,
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          ClipRRect(
            borderRadius: BorderRadius.circular(4),
            child: SizedBox(
              height: 6,
              child: Row(
                children: [
                  Expanded(
                    flex: (homePercent * 100).toInt(),
                    child: Container(color: AppColors.primary),
                  ),
                  Expanded(
                    flex: ((1 - homePercent) * 100).toInt(),
                    child: Container(color: AppColors.accent),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  double _parseValue(String? value) {
    if (value == null) return 0;
    final numeric = value.replaceAll(RegExp(r'[^0-9.]'), '');
    return double.tryParse(numeric) ?? 0;
  }
}
