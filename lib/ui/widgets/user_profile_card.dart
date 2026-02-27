import 'package:bf6stats/core/extensions/int_extensions.dart';
import 'package:bf6stats/domain/models/stats_model.dart';
import 'package:flutter/material.dart';

class UserProfileCard extends StatelessWidget {
  final StatsModel stats;

  const UserProfileCard({super.key, required this.stats});

  @override
  Widget build(BuildContext context) {
    // Calculate best class
    ClassStat? bestClass;
    if (stats.classes.isNotEmpty) {
      final sortedClasses = List<ClassStat>.from(stats.classes);
      sortedClasses.sort(
        (a, b) => b.kills.compareTo(a.kills),
      ); // Sort by kills for now
      bestClass = sortedClasses.first;
    }

    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: const Color(0xFF121212), // Dark background matching image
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
          // Header: Avatar, Name, Emblem
          Row(
            children: [
              Container(
                width: 64,
                height: 64,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8),
                  image:
                      stats.classes.isNotEmpty &&
                          stats.classes.first.image.isNotEmpty
                      ? DecorationImage(
                          image: NetworkImage(
                            stats.avatar.isNotEmpty
                                ? stats.avatar
                                : 'https://api.dicebear.com/9.x/bottts/svg?seed=${stats.userName}',
                          ),
                          fit: BoxFit.cover,
                        )
                      : null,
                  color: Colors.grey[800],
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      stats.userName,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 25,
                        fontWeight: FontWeight.bold,
                        fontFamily: 'Inter',
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      '[${stats.platform}] ID:${stats.userId}',
                      style: TextStyle(color: Colors.grey[400], fontSize: 14),
                    ),
                  ],
                ),
              ),
              SizedBox(
                width: 100,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF1E1E1E),
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                    side: BorderSide(
                      color: Colors.white.withValues(alpha: 0.1),
                    ),
                  ),
                  child: const Text(
                    'Voltar',
                    style: TextStyle(color: Colors.white, fontSize: 16),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 32),

          // Key Stats Row
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _buildStatItem('K/D', stats.killDeath.toStringAsFixed(2)),
              _buildStatItem('KPM', stats.killsPerMinute.toStringAsFixed(2)),
              _buildStatItem('Win%', stats.winPercent.toStringAsFixed(2)),
              _buildStatItem(
                'Support',
                bestClass?.className ?? 'N/A',
                labelOverride: 'Best class',
              ),
              _buildStatItem('Accuracy', stats.accuracy.toStringAsFixed(2)),
            ],
          ),
          const SizedBox(height: 32),

          // Time Played
          Row(
            children: [
              Text(
                'Time played',
                style: TextStyle(color: Colors.grey[400], fontSize: 14),
              ),
              const SizedBox(width: 8),
              Text(
                stats.secondsPlayed.secondsToTime(),
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),
        ],
      ),
    );
  }

  Widget _buildStatItem(String label, String value, {String? labelOverride}) {
    return Column(
      children: [
        Text(
          value,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          labelOverride ??
              label, // Use override if provided (e.g. "Best class")
          style: TextStyle(color: Colors.grey[500], fontSize: 12),
        ),
      ],
    );
  }
}
