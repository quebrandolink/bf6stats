import 'package:bf6stats/domain/models/stats_model.dart';
import 'package:flutter/material.dart';

class GameModeSection extends StatelessWidget {
  final List<GameModeStat> gamemodes;
  final String title;

  const GameModeSection({
    super.key,
    required this.gamemodes,
    required this.title,
  });

  @override
  Widget build(BuildContext context) {
    // Aggregate stats
    int wins = 0;
    int losses = 0;
    int kills = 0;
    int assists = 0;
    int revives = 0;
    int matches = 0;
    int objectiveTime = 0;

    for (var mode in gamemodes) {
      wins += mode.wins;
      losses += mode.losses;
      kills += mode.kills;
      assists += mode.killAssists;
      revives += mode.revives;
      matches += mode.matches;
      objectiveTime += mode.secondsPlayed;
    }

    final winPercent = matches > 0
        ? (wins / matches * 100).toStringAsFixed(1)
        : '0.0';

    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            _buildStat('Wins', wins.toString()),
            _buildStat('Win %', winPercent),
            _buildStat('Kills', kills.toString()),
            _buildStat('Assists', assists.toString()),
          ],
        ),
        const SizedBox(height: 16),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            _buildStat('Losses', losses.toString()),
            _buildStat('Revives', revives.toString()),
            _buildStat(
              'Obj Time',
              '${(objectiveTime / 60).toStringAsFixed(1)}m',
            ),
            // Placeholder for alignment
            const SizedBox(width: 40),
          ],
        ),
      ],
    );
  }

  Widget _buildStat(String label, String value) {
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
          style: const TextStyle(
            color: Colors.white,
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }
}
