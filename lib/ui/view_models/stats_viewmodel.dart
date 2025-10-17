import 'package:flutter/material.dart';

import '../../data/http_repository.dart';
import '../../domain/models/player_model.dart';
import '../../domain/models/stats_model.dart';

class StatsViewModel with ChangeNotifier {
  final BattlefieldRepository _repository = BattlefieldRepository();

  List<Player> _players = [];
  List<Player> _selectedPlayers = [];
  List<PlayerStats> _stats = [];
  bool _isLoading = false;
  String _error = '';

  List<Player> get players => _players;
  List<PlayerStats> get stats => _stats;
  bool get isLoading => _isLoading;
  String get error => _error;

  List<Player> get selectedPlayers => _selectedPlayers;
  set selectedPlayers(List<Player> value) {
    _selectedPlayers = value;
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
    if (_selectedPlayers.isEmpty) return;
    if (_selectedPlayers.any(
      (player) =>
          player.personaId == null ||
          _selectedPlayers.any(
            (player) =>
                player.nucleusId == null ||
                _selectedPlayers.any((player) => player.platform == null),
          ),
    )) {
      _error = 'Player data not found';
      notifyListeners();
      return;
    }

    _isLoading = true;
    _error = '';
    notifyListeners();

    try {
      _stats = await _repository.getPlayerStats(_selectedPlayers);
    } catch (e) {
      _error = e.toString();
    }

    _isLoading = false;
    notifyListeners();
  }

  void clearData() {
    _players.clear();
    _stats = [];
    _error = '';
    notifyListeners();
  }
}
