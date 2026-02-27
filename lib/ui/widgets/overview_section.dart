import 'package:bf6stats/domain/models/stats_model.dart';
import 'package:flutter/material.dart';

class OverviewSection extends StatelessWidget {
  final StatsModel stats;

  const OverviewSection({super.key, required this.stats});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Top Row: Score/Min, K/D, Win%, Kills/Min
        Row(
          children: [
            Expanded(
              child: _buildMainStat(
                'Score/Min',
                stats.damagePerMinute.toStringAsFixed(2),
                Colors.deepOrange,
              ),
            ), // Using DPM as proxy for SPM
            const SizedBox(width: 1), // Divider gap
            Container(width: 1, height: 40, color: Colors.white10),
            const SizedBox(width: 1),
            Expanded(
              child: _buildMainStat(
                'Player K/D',
                stats.killDeath.toStringAsFixed(2),
                Colors.white,
              ),
            ),
            Container(width: 1, height: 40, color: Colors.white10),
            Expanded(
              child: _buildMainStat(
                'Win %',
                stats.winPercent.toStringAsFixed(2),
                Colors.white,
              ),
            ),
            Container(width: 1, height: 40, color: Colors.white10),
            Expanded(
              child: _buildMainStat(
                'Kills/Min',
                stats.killsPerMinute.toStringAsFixed(2),
                Colors.white,
              ),
            ),
          ],
        ),
        const SizedBox(height: 24),
        const Divider(color: Colors.white10, height: 1),
        const SizedBox(height: 24),

        // Secondary Stats Grid
        Column(
          children: [
            Row(
              children: [
                Expanded(
                  child: _buildSecondaryStat('Wins', stats.wins.toString()),
                ),
                const SizedBox(width: 1),
                Container(width: 1, height: 40, color: Colors.white10),
                const SizedBox(width: 1),
                Expanded(
                  child: _buildSecondaryStat('Losses', stats.loses.toString()),
                ),
                const SizedBox(width: 1),
                Container(width: 1, height: 40, color: Colors.white10),
                const SizedBox(width: 1),
                Expanded(
                  child: _buildSecondaryStat(
                    'K/D',
                    stats.killDeath.toStringAsFixed(2),
                  ),
                ),
                const SizedBox(width: 1),
                Container(width: 1, height: 40, color: Colors.white10),
                const SizedBox(width: 1),
                Expanded(
                  child: _buildSecondaryStat(
                    'HS%',
                    stats.headshots.toStringAsFixed(2),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),
            const Divider(color: Colors.white10, height: 1),
            const SizedBox(height: 24),
            Row(
              children: [
                Expanded(
                  child: _buildSecondaryStat(
                    'Player Kills',
                    stats.kills.toString(),
                  ),
                ),
                const SizedBox(width: 1),
                Container(width: 1, height: 40, color: Colors.white10),
                const SizedBox(width: 1),
                Expanded(
                  child: _buildSecondaryStat('Deaths', stats.deaths.toString()),
                ),
                const SizedBox(width: 1),
                Container(width: 1, height: 40, color: Colors.white10),
                const SizedBox(width: 1),
                Expanded(
                  child: _buildSecondaryStat(
                    'Assists',
                    stats.killAssists.toString(),
                  ),
                ),
                const SizedBox(width: 1),
                Container(width: 1, height: 40, color: Colors.white10),
                const SizedBox(width: 1),
                Expanded(
                  child: _buildSecondaryStat(
                    'Revives',
                    stats.revives.toString(),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),
            const Divider(color: Colors.white10, height: 1),
            const SizedBox(height: 24),
            Row(
              children: [
                Expanded(
                  child: _buildSecondaryStat(
                    'Obj Captured',
                    stats.objective.captured.toString(),
                  ),
                ),
                const SizedBox(width: 1),
                Container(width: 1, height: 40, color: Colors.white10),
                const SizedBox(width: 1),
                Expanded(
                  child: _buildSecondaryStat(
                    'Obj Destroyed',
                    stats.objective.destroyed.toString(),
                  ),
                ),
                const SizedBox(width: 1),
                Container(width: 1, height: 40, color: Colors.white10),
                const SizedBox(width: 1),
                Expanded(
                  child: _buildSecondaryStat(
                    'Dmg/Min',
                    stats.damagePerMinute.toStringAsFixed(0),
                  ),
                ),
                const SizedBox(width: 1),
                Container(width: 1, height: 40, color: Colors.white10),
                const SizedBox(width: 1),
                Expanded(
                  child: _buildSecondaryStat(
                    'Obj Time',
                    '${(stats.objective.time.total / 60).toStringAsFixed(0)}m',
                  ),
                ),
              ],
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildMainStat(String label, String value, Color valueColor) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(
            color: Colors.grey[500],
            fontSize: 12,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          value,
          style: TextStyle(
            color: valueColor,
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }

  Widget _buildSecondaryStat(String label, String value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(
            color: Colors.grey[500],
            fontSize: 11,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          value,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }
}
