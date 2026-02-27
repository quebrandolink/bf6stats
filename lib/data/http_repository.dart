import 'dart:convert';

import 'package:bf6stats/domain/interface/stats_repository.dart';
import 'package:http/http.dart' as http;
import 'package:logging/logging.dart';

import '../domain/models/player_model.dart';
import '../domain/models/stats_model.dart';

class GametoolsRepository implements StatsRepository {
  static const String _baseUrl = 'https://api.gametools.network';
  final logger = Logger('GametoolsRepository');

  @override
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
    } catch (e, s) {
      logger.warning('Falha ao obter dados do jogador', e, s);
      throw Exception('Falha ao obter dados do jogador: $e');
    }
  }

  @override
  Future<List<StatsModel>> getMultiplePlayerStats(List<Player> players) async {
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
        logger.info('Response status: 200');

        // Tratamento para um único jogador
        // Quando é um player, o backend retorna o objeto diretamente
        if (players.length == 1 && data is Map<String, dynamic>) {
          logger.info('Single player stats - response is Map');
          try {
            final stats = StatsModel.fromJson(data);
            return [stats];
          } catch (e) {
            logger.warning('Error parsing single player stats', e);
            return [];
          }
        }

        // Tratamento para múltiplos jogadores
        // Quando são múltiplos players, o backend retorna {data: [...]}
        if (data is Map<String, dynamic> && data.containsKey('data')) {
          final playerStats = data['data'];

          if (playerStats == null) {
            logger.warning('Response data is null');
            return [];
          }

          if (playerStats is! List) {
            logger.warning('Expected List but got ${playerStats.runtimeType}');
            return [];
          }

          if (playerStats.isEmpty) {
            logger.info('No player stats found');
            return [];
          }

          final stats = playerStats
              .map((stat) {
                try {
                  return StatsModel.fromJson(stat as Map<String, dynamic>);
                } catch (e) {
                  logger.warning('Error parsing player stats', e);
                  return null;
                }
              })
              .whereType<StatsModel>()
              .toList();

          return stats;
        }

        logger.warning('Unexpected response format: ${data.runtimeType}');
        return [];
      }
      throw Exception('Falha ao obter estatísticas: ${response.statusCode}');
    } catch (e, s) {
      logger.warning('Falha ao obter estatísticas', e, s);
      throw Exception('Falha ao obter estatísticas: $e');
    }
  }

  @override
  Future<StatsModel> getStats(Player player) async {
    try {
      final url = Uri.parse(
        '$_baseUrl/bf6/stats/?categories=multiplayer&raw=false&format_values=true&seperation=false&name=${player.name}&platform=${player.platform}&skip_battlelog=true',
      );
      final headers = {'Content-Type': 'application/json'};

      final response = await http.get(url, headers: headers);

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        logger.info('Response status: 200');
        final stats = StatsModel.fromJson(data);
        return stats;
      } else {
        final data = json.decode(response.body);
        logger.warning('Response status: ${response.statusCode} - $data');
        throw Exception('Falha ao obter estatísticas: ${response.statusCode}');
      }
    } catch (e, s) {
      logger.warning('Falha ao obter estatísticas', e, s);
      throw Exception('Falha ao obter estatísticas: $e');
    }
  }
}
