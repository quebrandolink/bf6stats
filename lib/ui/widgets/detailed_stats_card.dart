import 'package:bf6stats/domain/models/stats_model.dart';
import 'package:flutter/material.dart';

class DetailedStatsCard extends StatelessWidget {
  final StatsModel stats;

  const DetailedStatsCard({super.key, required this.stats});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: const Color(0xFF121212),
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.2),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Detailed stats',
            style: TextStyle(
              color: Colors.white,
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 24),
          GridView.count(
            crossAxisCount: 5, // 5 columns as per image
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            mainAxisSpacing: 24,
            crossAxisSpacing: 5,
            childAspectRatio: 4, // Adjust as needed
            children: [
              _buildStatItem('Kills', stats.kills.toString()),
              _buildStatItem('Deaths', stats.deaths.toString()),
              _buildStatItem('Headshots', stats.headshots.toStringAsFixed(2)),
              _buildStatItem('Kill assists', stats.killAssists.toString()),
              _buildStatItem('Wins', stats.wins.toString()),

              _buildStatItem('Losses', stats.loses.toString()),
              _buildStatItem('Revives', stats.revives.toString()),
              _buildStatItem(
                'Repairs',
                stats.repairs.toString(),
              ), // Assuming repairs exists or use 0
              _buildStatItem(
                'infan K/D',
                stats.infantryKillDeath.toStringAsFixed(2),
              ), // Assuming infantry K/D exists or use K/D
              _buildStatItem(
                'Heals',
                stats.heals.toString(),
              ), // Assuming heals exists

              _buildStatItem(
                'Headshots',
                stats.headShots.toString(),
              ), // Number of HS kills
              _buildStatItem('Saviour kills', stats.saviorKills.toString()),
              _buildStatItem(
                'Win precentage',
                '${stats.winPercent.toStringAsFixed(2)}%',
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildStatItem(String label, String value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          value,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 22,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 8),
        Text(label, style: TextStyle(color: Colors.white24, fontSize: 12)),
      ],
    );
  }
}
