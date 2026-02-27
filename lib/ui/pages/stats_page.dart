import 'package:bf6stats/ui/widgets/classes_section.dart';
import 'package:bf6stats/ui/widgets/detailed_stats_card.dart';
import 'package:bf6stats/ui/widgets/user_profile_card.dart';
import 'package:bf6stats/ui/widgets/vehicle_card.dart';
import 'package:bf6stats/ui/widgets/weapon_card.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../view_models/stats_viewmodel.dart';

class StatsPage extends StatefulWidget {
  const StatsPage({super.key});

  @override
  State<StatsPage> createState() => _StatsPageState();
}

class _StatsPageState extends State<StatsPage> {
  final ScrollController _scrollController = ScrollController();

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0A0A0A), // Very dark background
      body: Consumer<StatsViewModel>(
        builder: (context, viewModel, child) {
          if (viewModel.isLoading) {
            return const Center(
              child: CircularProgressIndicator(color: Colors.cyan),
            );
          }

          if (viewModel.error.isNotEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(
                    Icons.error_outline,
                    size: 64,
                    color: Colors.redAccent,
                  ),
                  const SizedBox(height: 16),
                  Text(
                    viewModel.error,
                    style: const TextStyle(color: Colors.white70, fontSize: 16),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 16),
                  ElevatedButton.icon(
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    label: const Text('Voltar'),
                    icon: const Icon(Icons.arrow_back),
                  ),
                ],
              ),
            );
          }

          if (viewModel.stats == null) {
            return const Center(
              child: Text(
                'Não foram encontrados dados para este jogador.',
                style: TextStyle(color: Colors.white54),
              ),
            );
          }

          final stats = viewModel.stats!;
          final filteredWeapons = viewModel.filteredWeapons;
          final filteredVehicles = viewModel.filteredVehicles;

          return SingleChildScrollView(
            controller: _scrollController,
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 24),
                UserProfileCard(stats: stats),
                const SizedBox(height: 24),
                DetailedStatsCard(stats: stats),
                const SizedBox(height: 24),
                ClassesSection(classes: stats.classes),
                const SizedBox(height: 50),

                // Weapons Section
                _buildSectionHeader(
                  'Armas',
                  viewModel.weaponSortOption,
                  (query) => viewModel.setWeaponSearchQuery(query),
                  (sort) => viewModel.setWeaponSortOption(sort),
                  viewModel.weaponSortOptions,
                ),
                const SizedBox(height: 16),
                ConstrainedBox(
                  constraints: const BoxConstraints(maxHeight: 400),
                  child: ListView.builder(
                    shrinkWrap: true,
                    itemCount: filteredWeapons.length,
                    itemBuilder: (context, index) =>
                        WeaponCard(weapon: filteredWeapons[index]),
                  ),
                ),

                const SizedBox(height: 50),

                // Vehicles Section
                _buildSectionHeader(
                  'Veículos',
                  viewModel.vehicleSortOption,
                  (query) => viewModel.setVehicleSearchQuery(query),
                  (sort) => viewModel.setVehicleSortOption(sort),
                  viewModel.vehicleSortOptions,
                ),
                const SizedBox(height: 16),
                ConstrainedBox(
                  constraints: const BoxConstraints(maxHeight: 400),
                  child: ListView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: filteredVehicles.length, // Show top 5
                    itemBuilder: (context, index) =>
                        VehicleCard(vehicle: filteredVehicles[index]),
                  ),
                ),
                const SizedBox(height: 32),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildSectionHeader(
    String title,
    String sortLabel,
    Function(String)? onSearchChanged,
    Function(String)? onSortChanged,
    List<String> sortOptions,
  ) {
    return Row(
      children: [
        Text(
          title,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: Container(
            height: 50,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            decoration: BoxDecoration(
              color: const Color(0xFF1E1E1E),
              borderRadius: BorderRadius.circular(8),
            ),
            alignment: Alignment.centerLeft,
            child: TextField(
              onChanged: onSearchChanged,
              style: const TextStyle(color: Colors.white),
              decoration: InputDecoration(
                border: InputBorder.none,
                hintText: 'Pesquisar por $title'.toLowerCase(),
                hintStyle: TextStyle(color: Colors.grey[600]),
              ),
            ),
          ),
        ),
        const SizedBox(width: 16),
        // ordenação
        Container(
          height: 50,
          padding: const EdgeInsets.symmetric(horizontal: 16),
          decoration: BoxDecoration(
            color: const Color(0xFF1E1E1E),
            borderRadius: BorderRadius.circular(8),
          ),
          alignment: Alignment.center,
          child: sortOptions.isNotEmpty
              ? DropdownButtonHideUnderline(
                  child: DropdownButton<String>(
                    value: sortOptions.contains(sortLabel) ? sortLabel : null,
                    dropdownColor: const Color(0xFF1E1E1E),
                    icon: const Icon(
                      Icons.arrow_drop_down,
                      color: Colors.white,
                    ),
                    hint: Text(
                      sortLabel,
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    items: sortOptions.map((String value) {
                      return DropdownMenuItem<String>(
                        value: value,
                        child: Text(
                          value,
                          style: const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      );
                    }).toList(),
                    onChanged: (value) {
                      if (value != null && onSortChanged != null) {
                        onSortChanged(value);
                      }
                    },
                  ),
                )
              : Row(
                  children: [
                    Text(
                      sortLabel,
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(width: 8),
                    const Icon(Icons.arrow_drop_down, color: Colors.white),
                  ],
                ),
        ),
      ],
    );
  }
}
