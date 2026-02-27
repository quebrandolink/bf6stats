import 'package:bf6stats/core/extensions/double_extensions.dart';
import 'package:bf6stats/core/extensions/int_extensions.dart';
import 'package:bf6stats/domain/models/stats_model.dart';
import 'package:flutter/material.dart';

class WeaponCard extends StatelessWidget {
  final WeaponStat weapon;

  const WeaponCard({super.key, required this.weapon});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 16),
      child: Row(
        children: [
          // Weapon Image & Name
          SizedBox(
            width: 150,
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        weapon.weaponName,
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 14,
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                      Container(
                        width: 80,
                        height: 40,
                        decoration: BoxDecoration(
                          image: DecorationImage(
                            image: NetworkImage(weapon.image),
                            fit: BoxFit.contain,
                          ),
                        ),
                      ),
                      Text(
                        weapon.type,
                        style: TextStyle(color: Colors.grey[500], fontSize: 12),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          // Stats Columns
          Expanded(child: _buildStat(weapon.kills.toString(), 'Kills')),
          Expanded(
            child: _buildStat(weapon.killsPerMinute.toStringAsFixed(2), 'KPM'),
          ),
          Expanded(
            child: _buildStat(weapon.accuracy.toPercentage(), 'Accuracy'),
          ),
          Expanded(
            child: _buildStat(weapon.damagePerMinute.toStringAsFixed(0), 'DPM'),
          ), // DPM might not be in Weapon, checking model
          Expanded(child: _buildStat(weapon.headshots.toString(), 'Headshots')),
          Expanded(
            child: _buildStat(weapon.hitVKills.toStringAsFixed(2), 'Hit/kill'),
          ),
          Expanded(
            child: _buildStat(
              weapon.timeEquipped.secondsToTime(),
              'Time Equipped',
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStat(String value, String label) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          value,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 14,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 4),
        Text(label, style: TextStyle(color: Colors.grey[500], fontSize: 12)),
      ],
    );
  }
}
