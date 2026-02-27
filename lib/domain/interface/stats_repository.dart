import '../models/player_model.dart';
import '../models/stats_model.dart';

abstract class StatsRepository {
  Future<List<Player>> getPlayerId(String gamertag);

  Future<StatsModel> getStats(Player player);

  Future<List<StatsModel>> getMultiplePlayerStats(List<Player> players);
}
