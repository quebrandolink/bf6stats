import 'dart:convert';

import 'package:http/http.dart' as http;

import '../domain/models/player_model.dart';
import '../domain/models/stats_model.dart';

class BattlefieldRepository {
  static const String _baseUrl = 'https://api.gametools.network';

  Future<List<Player>> getPlayerId(String gamertag) async {
    try {
      final response = await http.get(
        Uri.parse('$_baseUrl/bf2042/player/?name=$gamertag'),
      );

      final data = json.decode(response.body);
      if (response.statusCode == 200) {
        final results = data['results'] as List;
        final players = results
            .map((player) => Player.fromJson(player))
            .toList();
        return players;
      } else if (response.statusCode == 404) {
        final errors = data['errors'] as List;
        throw Exception(errors.join(', '));
      }

      throw Exception(
        'Falha ao obter dados do jogador: ${response.statusCode}',
      );
    } catch (e) {
      throw Exception('Falha ao obter dados do jogador: $e');
    }
  }

  Future<List<PlayerStats>> getPlayerStats(List<Player> players) async {
    try {
      final response = await http.post(
        Uri.parse('$_baseUrl/bf6/multiple/?raw=false&format_values=true'),
        headers: {'Content-Type': 'application/json'},
        body: json.encode(
          players
              .map(
                (player) => {
                  "player_id": player.personaId,
                  "user_id": player.nucleusId,
                  "platform": player.platform,
                },
              )
              .toList(),
        ),
      );

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        final playerStats = data['playerStats'] as List;
        final stats = playerStats
            .map((stats) => PlayerStats.fromJson(stats))
            .toList();
        return stats;
      }
      throw Exception('Falha ao obter estatísticas: ${response.statusCode}');
    } catch (e) {
      throw Exception('Falha ao obter estatísticas: $e');
    }
  }
}
