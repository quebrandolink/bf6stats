import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../domain/models/stats_model.dart';
import '../view_models/stats_viewmodel.dart';
import '../widgets/stats_card.dart';

class StatsPage extends StatefulWidget {
  const StatsPage({super.key});

  @override
  State<StatsPage> createState() => _StatsPageState();
}

class _StatsPageState extends State<StatsPage>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  bool _showOnlyGlobal = false;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 5, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('ESTATÍSTICAS DO JOGADOR'),
        backgroundColor: Colors.red,
        foregroundColor: Colors.white,

        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 8.0),
            child: Row(
              children: [
                Text(
                  'Globais',
                  style: TextStyle(
                    color: Colors.white.withValues(alpha: 0.9),
                    fontSize: 12,
                  ),
                ),
                Checkbox(
                  value: _showOnlyGlobal,
                  onChanged: (value) {
                    setState(() {
                      _showOnlyGlobal = value ?? false;
                    });
                  },
                  activeColor: Colors.white,
                  checkColor: Colors.red,
                ),
              ],
            ),
          ),
        ],
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(60.0),
          child: Column(
            children: [
              TabBar(
                controller: _tabController,
                isScrollable: true,
                tabs: const [
                  Tab(text: 'Visão Geral'),
                  Tab(text: 'Combate'),
                  Tab(text: 'Objetivos'),
                  Tab(text: 'Veículos'),
                  Tab(text: 'Armas'),
                ],
              ),
            ],
          ),
        ),
      ),
      body: Consumer<StatsViewModel>(
        builder: (context, viewModel, child) {
          if (viewModel.isLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (viewModel.error.isNotEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.error, size: 64, color: Colors.red),
                  const SizedBox(height: 16),
                  Text(
                    viewModel.error,
                    style: const TextStyle(fontSize: 18),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            );
          }

          if (viewModel.stats.isEmpty) {
            return const Center(child: Text('Nenhuma estatística encontrada'));
          }

          return TabBarView(
            controller: _tabController,
            children: [
              _buildOverviewTab(viewModel),
              _buildCombatTab(viewModel),
              _buildObjectivesTab(viewModel),
              _buildVehiclesTab(viewModel),
              _buildWeaponsTab(viewModel),
            ],
          );
        },
      ),
    );
  }

  // Filtra estatísticas baseado no checkbox
  List<StatField> _filterStats(List<StatField> stats) {
    if (!_showOnlyGlobal) return stats;

    return stats.where((stat) {
      // Verifica se é um dado global (não tem GameMode específico)
      final isGlobal =
          stat.fields.isEmpty ||
          stat.fields.any((field) => field.value == 'global');
      return isGlobal;
    }).toList();
  }

  Widget _buildOverviewTab(StatsViewModel viewModel) {
    final allStats = viewModel.stats
        .expand((s) => s.categories.expand((c) => c.catFields))
        .toList();

    final overviewStats = allStats.where((stat) {
      final name = stat.name.toLowerCase();
      return name.contains('score') ||
          name.contains('time') ||
          name.contains('spm') ||
          name.contains('kd') ||
          name.contains('win') ||
          name.contains('loss');
    }).toList();

    final filteredStats = _filterStats(overviewStats);

    return _buildStatsList(filteredStats);
  }

  Widget _buildCombatTab(StatsViewModel viewModel) {
    final allStats = viewModel.stats
        .expand((s) => s.categories.expand((c) => c.catFields))
        .toList();

    final combatStats = allStats.where((stat) {
      final name = stat.name.toLowerCase();
      return name.contains('kill') ||
          name.contains('death') ||
          name.contains('assist') ||
          name.contains('headshot') ||
          name.contains('accuracy');
    }).toList();

    final filteredStats = _filterStats(combatStats);

    return _buildStatsList(filteredStats);
  }

  Widget _buildObjectivesTab(StatsViewModel viewModel) {
    final allStats = viewModel.stats
        .expand((s) => s.categories.expand((c) => c.catFields))
        .toList();

    final objectiveStats = allStats.where((stat) {
      final name = stat.name.toLowerCase();
      return name.contains('capture') ||
          name.contains('defend') ||
          name.contains('objective') ||
          name.contains('obj_');
    }).toList();

    final filteredStats = _filterStats(objectiveStats);

    return _buildStatsList(filteredStats);
  }

  Widget _buildVehiclesTab(StatsViewModel viewModel) {
    final allStats = viewModel.stats
        .expand((s) => s.categories.expand((c) => c.catFields))
        .toList();

    final vehicleStats = allStats.where((stat) {
      final name = stat.name.toLowerCase();
      return name.contains('vehicle') ||
          name.contains('veh') ||
          name.contains('tank') ||
          name.contains('air') ||
          name.contains('transport');
    }).toList();

    final filteredStats = _filterStats(vehicleStats);

    return _buildStatsList(filteredStats);
  }

  Widget _buildWeaponsTab(StatsViewModel viewModel) {
    final allStats = viewModel.stats
        .expand((s) => s.categories.expand((c) => c.catFields))
        .toList();

    final weaponStats = allStats.where((stat) {
      final name = stat.name.toLowerCase();
      return name.contains('weapon') ||
          name.contains('wp_') ||
          name.contains('gun') ||
          name.contains('rifle');
    }).toList();

    final filteredStats = _filterStats(weaponStats);

    return _buildStatsList(filteredStats);
  }

  Widget _buildStatsList(List<StatField> stats) {
    if (stats.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.filter_alt_off, size: 64, color: Colors.grey.shade400),
            const SizedBox(height: 16),
            Text(
              _showOnlyGlobal
                  ? 'Nenhum dado global encontrado'
                  : 'Nenhuma estatística encontrada',
              style: const TextStyle(fontSize: 16, color: Colors.grey),
            ),
          ],
        ),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.all(16.0),
      itemCount: stats.length,
      itemBuilder: (context, index) {
        final field = stats[index];
        return StatsCard(
          statName: field.name,
          statValue: field.value,
          gameMode: field.fields.isNotEmpty
              ? field.fields.first.value
              : 'Global',
        );
      },
    );
  }
}
