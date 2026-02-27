import 'package:bf6stats/core/extensions/int_extensions.dart';
import 'package:bf6stats/domain/models/stats_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class ClassesSection extends StatelessWidget {
  final List<ClassStat> classes;

  const ClassesSection({super.key, required this.classes});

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
            'Classes',
            style: TextStyle(
              color: Colors.white,
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 24),
          ListView.separated(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: classes.length,
            separatorBuilder: (context, index) => const SizedBox(height: 24),
            itemBuilder: (context, index) {
              classes.sort((a, b) => b.kills.compareTo(a.kills));
              final playerClass = classes[index];
              return Row(
                children: [
                  // Class Icon/Name
                  SizedBox(
                    width: 100,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          playerClass.className,
                          style: const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 14,
                          ),
                        ),
                        const SizedBox(height: 8),
                        // Placeholder for class icon if image is not suitable
                        playerClassIcon(playerClass.image),
                      ],
                    ),
                  ),

                  // Stats Columns
                  Expanded(
                    child: _buildClassStat(
                      playerClass.killDeath.toStringAsFixed(2),
                      'K/D',
                    ),
                  ),
                  Expanded(
                    child: _buildClassStat(
                      playerClass.kills.toString(),
                      'Kills',
                    ),
                  ),
                  Expanded(
                    child: _buildClassStat(
                      playerClass.kpm.toStringAsFixed(2),
                      'KPM',
                    ),
                  ),
                  Expanded(
                    child: _buildClassStat(
                      playerClass.secondsPlayed.secondsToTime(),
                      'Time played',
                    ),
                  ),
                ],
              );
            },
          ),
        ],
      ),
    );
  }

  Widget playerClassIcon(String url, {double size = 40}) {
    // Se for SVG use SvgPicture, senão Image.network
    if (url.toLowerCase().endsWith('.svg')) {
      return SizedBox(
        width: size,
        height: size,
        child: SvgPicture.network(
          url,
          fit: BoxFit.contain,
          placeholderBuilder: (context) => Center(
            child: SizedBox(
              width: size * 0.5,
              height: size * 0.5,
              child: const CircularProgressIndicator(strokeWidth: 2),
            ),
          ),
          // Opcional: tratar falha de carregamento
          semanticsLabel: 'Ícone da classe',
        ),
      );
    } else {
      return Image.network(
        url,
        width: size,
        height: size,
        fit: BoxFit.contain,
        errorBuilder: (context, error, stackTrace) =>
            Icon(Icons.broken_image, size: size),
        loadingBuilder: (context, child, loadingProgress) {
          if (loadingProgress == null) return child;
          return Center(
            child: SizedBox(
              width: size * 0.5,
              height: size * 0.5,
              child: CircularProgressIndicator(
                value: loadingProgress.expectedTotalBytes != null
                    ? loadingProgress.cumulativeBytesLoaded /
                          loadingProgress.expectedTotalBytes!
                    : null,
              ),
            ),
          );
        },
      );
    }
  }

  Widget _buildClassStat(String value, String label) {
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
