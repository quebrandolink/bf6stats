import 'package:flutter/material.dart';

import '../../domain/interface/stats_repository.dart';
import '../../domain/models/player_model.dart';
import '../../domain/models/stats_model.dart';

class StatsViewModel with ChangeNotifier {
  final StatsRepository _repository;
  StatsViewModel(this._repository);

  List<Player> _players = [];
  Player? _selectedPlayer;
  StatsModel? _stats;
  bool _isLoading = false;
  String _error = '';

  List<Player> get players => _players;
  StatsModel? get stats => _stats;
  bool get isLoading => _isLoading;
  String get error => _error;

  Player? get selectedPlayer => _selectedPlayer;
  set selectedPlayer(Player? value) {
    _selectedPlayer = value;
    notifyListeners();
  }

  Future<void> searchPlayer(String gamertag) async {
    _isLoading = true;
    _error = '';
    notifyListeners();

    try {
      _players = await _repository.getPlayerId(gamertag);
      if (_players.isEmpty) {
        _error = 'Player not found';
      }
    } catch (e) {
      _error = e.toString();
    }

    _isLoading = false;
    notifyListeners();
  }

  Future<void> fetchStats() async {
    if (_selectedPlayer == null) return;
    if (_selectedPlayer!.personaId == null ||
        _selectedPlayer!.nucleusId == null ||
        _selectedPlayer!.platform == null) {
      _error = 'Player data not found';
      notifyListeners();
      return;
    }

    _isLoading = true;
    _error = '';
    notifyListeners();

    try {
      _stats = await _repository.getStats(_selectedPlayer!);
    } catch (e) {
      _error = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  void clearData() {
    _players.clear();
    _stats = null;
    _selectedPlayer = null;
    _error = '';
    notifyListeners();
  }

  // Weapon Filtering & Sorting
  String _weaponSearchQuery = '';
  String _weaponSortOption = 'Kills';
  final List<String> _weaponSortOptions = [
    'Kills',
    'KPM',
    'Accuracy',
    'Headshots',
  ];

  String get weaponSearchQuery => _weaponSearchQuery;
  String get weaponSortOption => _weaponSortOption;
  List<String> get weaponSortOptions => _weaponSortOptions;

  void setWeaponSearchQuery(String query) {
    _weaponSearchQuery = query;
    notifyListeners();
  }

  void setWeaponSortOption(String option) {
    _weaponSortOption = option;
    notifyListeners();
  }

  List<WeaponStat> get filteredWeapons {
    if (_stats == null) return [];

    final allWeapons = _stats!.weapons;

    var filtered = allWeapons.where((w) {
      return w.weaponName.toLowerCase().contains(
        _weaponSearchQuery.toLowerCase(),
      );
    }).toList();

    filtered.sort((a, b) {
      switch (_weaponSortOption) {
        case 'Kills':
          return b.kills.compareTo(a.kills);
        case 'KPM':
          return b.killsPerMinute.compareTo(a.killsPerMinute);
        case 'Accuracy':
          return b.accuracy.compareTo(a.accuracy);
        case 'Headshots':
          return b.headshots.compareTo(a.headshots);
        default:
          return b.kills.compareTo(a.kills);
      }
    });

    return filtered;
  }

  // Vehicles Filtering & Sorting
  String _vehicleSearchQuery = '';
  String _vehicleSortOption = 'Kills';
  final List<String> _vehicleSortOptions = [
    'Kills',
    'KPM',
    'Distance Traveled',
    'Damage',
  ];

  String get vehicleSearchQuery => _vehicleSearchQuery;
  String get vehicleSortOption => _vehicleSortOption;
  List<String> get vehicleSortOptions => _vehicleSortOptions;

  void setVehicleSearchQuery(String query) {
    _vehicleSearchQuery = query;
    notifyListeners();
  }

  void setVehicleSortOption(String option) {
    _vehicleSortOption = option;
    notifyListeners();
  }

  List<VehicleStat> get filteredVehicles {
    if (_stats == null) return [];

    final allVehicles = _stats!.vehicles;

    var filtered = allVehicles.where((v) {
      return v.vehicleName.toLowerCase().contains(
        _vehicleSearchQuery.toLowerCase(),
      );
    }).toList();

    filtered.sort((a, b) {
      switch (_vehicleSortOption) {
        case 'Kills':
          return b.kills.compareTo(a.kills);
        case 'KPM':
          return b.killsPerMinute.compareTo(a.killsPerMinute);
        case 'Distance Traveled':
          return b.distanceTraveled.compareTo(a.distanceTraveled);
        case 'Damage':
          return b.damage.compareTo(a.damage);
        default:
          return b.kills.compareTo(a.kills);
      }
    });

    return filtered;
  }
}
