import 'package:flutter/material.dart';

class StatsCard extends StatelessWidget {
  final String statName;
  final String statValue;
  final String gameMode;

  const StatsCard({
    super.key,
    required this.statName,
    required this.statValue,
    required this.gameMode,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.zero),
      margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      child: ListTile(
        title: Text(
          _formatStatName(statName),
          style: const TextStyle(fontSize: 14),
        ),
        subtitle: Text(
          'Modo de jogo: $gameMode',
          style: TextStyle(fontSize: 10),
        ),
        trailing: Text(
          statValue,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: Colors.red,
          ),
        ),
      ),
    );
  }

  String _formatStatName(String name) {
    // Convert camelCase or snake_case to readable format
    return name
        .replaceAll('_', ' ')
        .split(' ')
        .map((word) {
          if (word.isEmpty) return '';
          return word[0].toUpperCase() + word.substring(1);
        })
        .join(' ')
        .replaceAll(RegExp(r'(?<=[a-z])(?=[A-Z])'), ' ');
  }
}
