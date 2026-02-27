import 'package:bf6stats/core/extensions/int_extensions.dart';
import 'package:bf6stats/domain/models/stats_model.dart';
import 'package:flutter/material.dart';

class VehicleCard extends StatelessWidget {
  final VehicleStat vehicle;

  const VehicleCard({super.key, required this.vehicle});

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
                        vehicle.vehicleName,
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
                            image: NetworkImage(vehicle.image),
                            fit: BoxFit.contain,
                          ),
                        ),
                      ),
                      Text(
                        vehicle.type,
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
          Expanded(child: _buildStat(vehicle.kills.toString(), 'Kills')),
          Expanded(
            child: _buildStat(vehicle.killsPerMinute.toStringAsFixed(2), 'KPM'),
          ),
          Expanded(
            child: _buildStat(
              vehicle.distanceTraveled.toDistanceMetric(),
              'Distance Traveled',
            ),
          ),
          Expanded(
            child: _buildStat(vehicle.damage.toStringAsFixed(0), 'Damage'),
          ), // DPM might not be in vehicle, checking model
          Expanded(
            child: _buildStat(vehicle.destroyed.toString(), 'Destroyed'),
          ),
          Expanded(
            child: _buildStat(vehicle.assists.toStringAsFixed(2), 'Assists'),
          ),
          Expanded(
            child: _buildStat(
              vehicle.timeIn.secondsToTime(),
              'Time In Vehicle',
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
