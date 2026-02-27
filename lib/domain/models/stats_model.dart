class StatsResponse {
  final List<StatsModel> data;

  StatsResponse({required this.data});

  factory StatsResponse.fromJson(Map<String, dynamic> json) {
    return StatsResponse(
      data: _asMapList(json['data']).map(StatsModel.fromJson).toList(),
    );
  }
}

class StatsModel {
  final String userId;
  final String avatar;
  final String userName;
  final String id;
  final double humanPrecentage;
  final int kills;
  final int deaths;
  final int wins;
  final int loses;
  final double killsPerMinute;
  final double damagePerMinute;
  final double killsPerMatch;
  final double damagePerMatch;
  final int headShots;
  final double winPercent;
  final double headshots;
  final double killDeath;
  final double infantryKillDeath;
  final int damage;
  final String timePlayed;
  final double accuracy;
  final int revives;
  final int heals;
  final int resupplies;
  final int repairs;
  final int squadmateRevive;
  final int thrownThrowables;
  final InRoundStats inRound;
  final int gadgetsDestoyed;
  final int playerTakeDowns;
  final int matchesPlayed;
  final int secondsPlayed;
  final DividedSecondsPlayed dividedSecondsPlayed;
  final int saviorKills;
  final int shotsFired;
  final int shotsHit;
  final int killAssists;
  final int vehiclesDestroyed;
  final int enemiesSpotted;
  final DividedKills dividedKills;
  final DividedDamage devidedDamage;
  final DividedAssists devidedAssists;
  final DistanceTraveled distanceTraveled;
  final Sector sector;
  final Objective objective;
  final List<XPStat> xp;
  final List<WeaponStat> weapons;
  final List<VehicleStat> vehicles;
  final List<WeaponGroupStat> weaponGroups;
  final List<VehicleGroupStat> vehicleGroups;
  final List<ClassStat> classes;
  final List<MapStat> maps;
  final List<GameModeStat> gameModes;
  final List<GameModeStat> gameModeGroups;
  final List<GadgetStat> gadgets;
  final List<GadgetGroupStat> gadgetGroups;
  final String bestClass;
  final bool hasResults;
  final String platform;
  final int platformId;
  final List<SeasonStats> seasons;
  final List<SeasonStats> redsec;

  StatsModel({
    required this.userId,
    required this.avatar,
    required this.userName,
    required this.id,
    required this.humanPrecentage,
    required this.kills,
    required this.deaths,
    required this.wins,
    required this.loses,
    required this.killsPerMinute,
    required this.damagePerMinute,
    required this.killsPerMatch,
    required this.damagePerMatch,
    required this.headShots,
    required this.winPercent,
    required this.headshots,
    required this.killDeath,
    required this.infantryKillDeath,
    required this.damage,
    required this.timePlayed,
    required this.accuracy,
    required this.revives,
    required this.heals,
    required this.resupplies,
    required this.repairs,
    required this.squadmateRevive,
    required this.thrownThrowables,
    required this.inRound,
    required this.gadgetsDestoyed,
    required this.playerTakeDowns,
    required this.matchesPlayed,
    required this.secondsPlayed,
    required this.dividedSecondsPlayed,
    required this.saviorKills,
    required this.shotsFired,
    required this.shotsHit,
    required this.killAssists,
    required this.vehiclesDestroyed,
    required this.enemiesSpotted,
    required this.dividedKills,
    required this.devidedDamage,
    required this.devidedAssists,
    required this.distanceTraveled,
    required this.sector,
    required this.objective,
    required this.xp,
    required this.weapons,
    required this.vehicles,
    required this.weaponGroups,
    required this.vehicleGroups,
    required this.classes,
    required this.maps,
    required this.gameModes,
    required this.gameModeGroups,
    required this.gadgets,
    required this.gadgetGroups,
    required this.bestClass,
    required this.hasResults,
    required this.platform,
    required this.platformId,
    required this.seasons,
    required this.redsec,
  });

  factory StatsModel.fromJson(Map<String, dynamic> json) {
    return StatsModel(
      userId: _asString(json['userId']),
      avatar: _asString(json['avatar']),
      userName: _asString(json['userName']),
      id: _asString(json['id']),
      humanPrecentage: _asDouble(json['humanPrecentage']),
      kills: _asInt(json['kills']),
      deaths: _asInt(json['deaths']),
      wins: _asInt(json['wins']),
      loses: _asInt(json['loses']),
      killsPerMinute: _asDouble(json['killsPerMinute']),
      damagePerMinute: _asDouble(json['damagePerMinute']),
      killsPerMatch: _asDouble(json['killsPerMatch']),
      damagePerMatch: _asDouble(json['damagePerMatch']),
      headShots: _asInt(json['headShots']),
      winPercent: _asDouble(json['winPercent']),
      headshots: _asDouble(json['headshots']),
      killDeath: _asDouble(json['killDeath']),
      infantryKillDeath: _asDouble(json['infantryKillDeath']),
      damage: _asInt(json['damage']),
      timePlayed: _asString(json['timePlayed']),
      accuracy: _asDouble(json['accuracy']),
      revives: _asInt(json['revives']),
      heals: _asInt(json['heals']),
      resupplies: _asInt(json['resupplies']),
      repairs: _asInt(json['repairs']),
      squadmateRevive: _asInt(json['squadmateRevive']),
      thrownThrowables: _asInt(json['thrownThrowables']),
      inRound: InRoundStats.fromJson(_asMap(json['inRound'])),
      gadgetsDestoyed: _asInt(json['gadgetsDestoyed']),
      playerTakeDowns: _asInt(json['playerTakeDowns']),
      matchesPlayed: _asInt(json['matchesPlayed']),
      secondsPlayed: _asInt(json['secondsPlayed']),
      dividedSecondsPlayed: DividedSecondsPlayed.fromJson(
        _asMap(json['dividedSecondsPlayed']),
      ),
      saviorKills: _asInt(json['saviorKills']),
      shotsFired: _asInt(json['shotsFired']),
      shotsHit: _asInt(json['shotsHit']),
      killAssists: _asInt(json['killAssists']),
      vehiclesDestroyed: _asInt(json['vehiclesDestroyed']),
      enemiesSpotted: _asInt(json['enemiesSpotted']),
      dividedKills: DividedKills.fromJson(_asMap(json['dividedKills'])),
      devidedDamage: DividedDamage.fromJson(_asMap(json['devidedDamage'])),
      devidedAssists: DividedAssists.fromJson(_asMap(json['devidedAssists'])),
      distanceTraveled: DistanceTraveled.fromJson(
        _asMap(json['distanceTraveled']),
      ),
      sector: Sector.fromJson(_asMap(json['sector'])),
      objective: Objective.fromJson(_asMap(json['objective'])),
      xp: _asMapList(json['XP']).map(XPStat.fromJson).toList(),
      weapons: _asMapList(json['weapons']).map(WeaponStat.fromJson).toList(),
      vehicles: _asMapList(json['vehicles']).map(VehicleStat.fromJson).toList(),
      weaponGroups: _asMapList(
        json['weaponGroups'],
      ).map(WeaponGroupStat.fromJson).toList(),
      vehicleGroups: _asMapList(
        json['vehicleGroups'],
      ).map(VehicleGroupStat.fromJson).toList(),
      classes: _asMapList(json['classes']).map(ClassStat.fromJson).toList(),
      maps: _asMapList(json['maps']).map(MapStat.fromJson).toList(),
      gameModes: _asMapList(
        json['gameModes'],
      ).map(GameModeStat.fromJson).toList(),
      gameModeGroups: _asMapList(
        json['gameModeGroups'],
      ).map(GameModeStat.fromJson).toList(),
      gadgets: _asMapList(json['gadgets']).map(GadgetStat.fromJson).toList(),
      gadgetGroups: _asMapList(
        json['gadgetGroups'],
      ).map(GadgetGroupStat.fromJson).toList(),
      bestClass: _asString(json['bestClass']),
      hasResults: _asBool(json['hasResults']),
      platform: _asString(json['platform']),
      platformId: _asInt(json['platformId']),
      seasons: _asMapList(json['seasons']).map(SeasonStats.fromJson).toList(),
      redsec: _asMapList(json['redsec']).map(SeasonStats.fromJson).toList(),
    );
  }
}

class InRoundStats {
  final int revives;
  final int resupplies;
  final int spotAssists;
  final int thrownThrowables;
  final int playerTakeDowns;

  InRoundStats({
    required this.revives,
    required this.resupplies,
    required this.spotAssists,
    required this.thrownThrowables,
    required this.playerTakeDowns,
  });

  factory InRoundStats.fromJson(Map<String, dynamic> json) {
    return InRoundStats(
      revives: _asInt(json['revives']),
      resupplies: _asInt(json['resupplies']),
      spotAssists: _asInt(json['spotAssists']),
      thrownThrowables: _asInt(json['thrownThrowables']),
      playerTakeDowns: _asInt(json['playerTakeDowns']),
    );
  }
}

class DividedSecondsPlayed {
  final int flying;
  final int driving;

  DividedSecondsPlayed({required this.flying, required this.driving});

  factory DividedSecondsPlayed.fromJson(Map<String, dynamic> json) {
    return DividedSecondsPlayed(
      flying: _asInt(json['flying']),
      driving: _asInt(json['driving']),
    );
  }
}

class DividedKills {
  final int ads;
  final int grenades;
  final int hipfire;
  final int longDistance;
  final int melee;
  final int multiKills;
  final int passenger;
  final int vehicle;
  final int roadkills;
  final int human;
  final Map<String, int> weapons;
  final InRoundKills inRound;

  DividedKills({
    required this.ads,
    required this.grenades,
    required this.hipfire,
    required this.longDistance,
    required this.melee,
    required this.multiKills,
    required this.passenger,
    required this.vehicle,
    required this.roadkills,
    required this.human,
    required this.weapons,
    required this.inRound,
  });

  factory DividedKills.fromJson(Map<String, dynamic> json) {
    return DividedKills(
      ads: _asInt(json['ads']),
      grenades: _asInt(json['grenades']),
      hipfire: _asInt(json['hipfire']),
      longDistance: _asInt(json['longDistance']),
      melee: _asInt(json['melee']),
      multiKills: _asInt(json['multiKills']),
      passenger: _asInt(json['passenger']),
      vehicle: _asInt(json['vehicle']),
      roadkills: _asInt(json['roadkills']),
      human: _asInt(json['human']),
      weapons: _asIntMap(json['weapons']),
      inRound: InRoundKills.fromJson(_asMap(json['inRound'])),
    );
  }
}

class InRoundKills {
  final int total;
  final int grenade;
  final int headshots;
  final int melee;
  final int multiKills;
  final Map<String, int> weapons;

  InRoundKills({
    required this.total,
    required this.grenade,
    required this.headshots,
    required this.melee,
    required this.multiKills,
    required this.weapons,
  });

  factory InRoundKills.fromJson(Map<String, dynamic> json) {
    return InRoundKills(
      total: _asInt(json['total']),
      grenade: _asInt(json['grenade']),
      headshots: _asInt(json['headshots']),
      melee: _asInt(json['melee']),
      multiKills: _asInt(json['multiKills']),
      weapons: _asIntMap(json['weapons']),
    );
  }
}

class DividedDamage {
  final int passenger;
  final int vehicleDriver;
  final int toVehicle;
  final InRoundDamage inRound;

  DividedDamage({
    required this.passenger,
    required this.vehicleDriver,
    required this.toVehicle,
    required this.inRound,
  });

  factory DividedDamage.fromJson(Map<String, dynamic> json) {
    return DividedDamage(
      passenger: _asInt(json['passenger']),
      vehicleDriver: _asInt(json['vehicleDriver']),
      toVehicle: _asInt(json['toVehicle']),
      inRound: InRoundDamage.fromJson(_asMap(json['inRound'])),
    );
  }
}

class InRoundDamage {
  final int asVehicle;

  InRoundDamage({required this.asVehicle});

  factory InRoundDamage.fromJson(Map<String, dynamic> json) {
    return InRoundDamage(asVehicle: _asInt(json['asVehicle']));
  }
}

class DividedAssists {
  final int driver;
  final int passenger;
  final int spot;
  final int pilot;
  final InRoundAssists inRound;

  DividedAssists({
    required this.driver,
    required this.passenger,
    required this.spot,
    required this.pilot,
    required this.inRound,
  });

  factory DividedAssists.fromJson(Map<String, dynamic> json) {
    return DividedAssists(
      driver: _asInt(json['driver']),
      passenger: _asInt(json['passenger']),
      spot: _asInt(json['spot']),
      pilot: _asInt(json['pilot']),
      inRound: InRoundAssists.fromJson(_asMap(json['inRound'])),
    );
  }
}

class InRoundAssists {
  final int total;

  InRoundAssists({required this.total});

  factory InRoundAssists.fromJson(Map<String, dynamic> json) {
    return InRoundAssists(total: _asInt(json['total']));
  }
}

class DistanceTraveled {
  final int foot;
  final int passenger;
  final int vehicle;

  DistanceTraveled({
    required this.foot,
    required this.passenger,
    required this.vehicle,
  });

  factory DistanceTraveled.fromJson(Map<String, dynamic> json) {
    return DistanceTraveled(
      foot: _asInt(json['foot']),
      passenger: _asInt(json['passenger']),
      vehicle: _asInt(json['vehicle']),
    );
  }
}

class Sector {
  final int captured;

  Sector({required this.captured});

  factory Sector.fromJson(Map<String, dynamic> json) {
    return Sector(captured: _asInt(json['captured']));
  }
}

class Objective {
  final ObjectiveTime time;
  final int armed;
  final int captured;
  final int neutralized;
  final int defused;
  final int destroyed;
  final InRoundObjective inRound;

  Objective({
    required this.time,
    required this.armed,
    required this.captured,
    required this.neutralized,
    required this.defused,
    required this.destroyed,
    required this.inRound,
  });

  factory Objective.fromJson(Map<String, dynamic> json) {
    return Objective(
      time: ObjectiveTime.fromJson(_asMap(json['time'])),
      armed: _asInt(json['armed']),
      captured: _asInt(json['captured']),
      neutralized: _asInt(json['neutralized']),
      defused: _asInt(json['defused']),
      destroyed: _asInt(json['destroyed']),
      inRound: InRoundObjective.fromJson(_asMap(json['inRound'])),
    );
  }
}

class ObjectiveTime {
  final int total;
  final int attacked;
  final int defended;

  ObjectiveTime({
    required this.total,
    required this.attacked,
    required this.defended,
  });

  factory ObjectiveTime.fromJson(Map<String, dynamic> json) {
    return ObjectiveTime(
      total: _asInt(json['total']),
      attacked: _asInt(json['attacked']),
      defended: _asInt(json['defended']),
    );
  }
}

class InRoundObjective {
  final int armed;
  final int captured;
  final int neutralized;
  final int defused;
  final int destroyed;

  InRoundObjective({
    required this.armed,
    required this.captured,
    required this.neutralized,
    required this.defused,
    required this.destroyed,
  });

  factory InRoundObjective.fromJson(Map<String, dynamic> json) {
    return InRoundObjective(
      armed: _asInt(json['armed']),
      captured: _asInt(json['captured']),
      neutralized: _asInt(json['neutralized']),
      defused: _asInt(json['defused']),
      destroyed: _asInt(json['destroyed']),
    );
  }
}

class XPStat {
  final int total;
  final int performance;
  final int accolades;

  XPStat({
    required this.total,
    required this.performance,
    required this.accolades,
  });

  factory XPStat.fromJson(Map<String, dynamic> json) {
    return XPStat(
      total: _asInt(json['total']),
      performance: _asInt(json['performance']),
      accolades: _asInt(json['accolades']),
    );
  }
}

class WeaponStat {
  final String type;
  final String weaponName;
  final String image;
  final String altImage;
  final String id;
  final int kills;
  final int damage;
  final int assistsDamage;
  final int bodyKills;
  final int headshotKills;
  final int hipfireKills;
  final int multiKills;
  final double accuracy;
  final double killsPerMinute;
  final double damagePerMinute;
  final double headshots;
  final double hitVKills;
  final int shotsHit;
  final int shotsFired;
  final int scopedKills;
  final int spawns;
  final int timeEquipped;

  WeaponStat({
    required this.type,
    required this.weaponName,
    required this.image,
    required this.altImage,
    required this.id,
    required this.kills,
    required this.damage,
    required this.assistsDamage,
    required this.bodyKills,
    required this.headshotKills,
    required this.hipfireKills,
    required this.multiKills,
    required this.accuracy,
    required this.killsPerMinute,
    required this.damagePerMinute,
    required this.headshots,
    required this.hitVKills,
    required this.shotsHit,
    required this.shotsFired,
    required this.scopedKills,
    required this.spawns,
    required this.timeEquipped,
  });

  factory WeaponStat.fromJson(Map<String, dynamic> json) {
    return WeaponStat(
      type: _asString(json['type']),
      weaponName: _asString(json['weaponName']),
      image: _asString(json['image']),
      altImage: _asString(json['altImage']),
      id: _asString(json['id']),
      kills: _asInt(json['kills']),
      damage: _asInt(json['damage']),
      assistsDamage: _asInt(json['assistsDamage']),
      bodyKills: _asInt(json['bodyKills']),
      headshotKills: _asInt(json['headshotKills']),
      hipfireKills: _asInt(json['hipfireKills']),
      multiKills: _asInt(json['multiKills']),
      accuracy: _asDouble(json['accuracy']),
      killsPerMinute: _asDouble(json['killsPerMinute']),
      damagePerMinute: _asDouble(json['damagePerMinute']),
      headshots: _asDouble(json['headshots']),
      hitVKills: _asDouble(json['hitVKills']),
      shotsHit: _asInt(json['shotsHit']),
      shotsFired: _asInt(json['shotsFired']),
      scopedKills: _asInt(json['scopedKills']),
      spawns: _asInt(json['spawns']),
      timeEquipped: _asInt(json['timeEquipped']),
    );
  }
}

class WeaponGroupStat extends WeaponStat {
  final String groupName;

  WeaponGroupStat({
    required this.groupName,
    required super.type,
    required super.weaponName,
    required super.image,
    required super.altImage,
    required super.id,
    required super.kills,
    required super.damage,
    required super.assistsDamage,
    required super.bodyKills,
    required super.headshotKills,
    required super.hipfireKills,
    required super.multiKills,
    required super.accuracy,
    required super.killsPerMinute,
    required super.damagePerMinute,
    required super.headshots,
    required super.hitVKills,
    required super.shotsHit,
    required super.shotsFired,
    required super.scopedKills,
    required super.spawns,
    required super.timeEquipped,
  });

  factory WeaponGroupStat.fromJson(Map<String, dynamic> json) {
    return WeaponGroupStat(
      groupName: _asString(json['groupName']),
      type: _asString(json['type']),
      weaponName: _asString(json['weaponName']),
      image: _asString(json['image']),
      altImage: _asString(json['altImage']),
      id: _asString(json['id']),
      kills: _asInt(json['kills']),
      damage: _asInt(json['damage']),
      assistsDamage: _asInt(json['assistsDamage']),
      bodyKills: _asInt(json['bodyKills']),
      headshotKills: _asInt(json['headshotKills']),
      hipfireKills: _asInt(json['hipfireKills']),
      multiKills: _asInt(json['multiKills']),
      accuracy: _asDouble(json['accuracy']),
      killsPerMinute: _asDouble(json['killsPerMinute']),
      damagePerMinute: _asDouble(json['damagePerMinute']),
      headshots: _asDouble(json['headshots']),
      hitVKills: _asDouble(json['hitVKills']),
      shotsHit: _asInt(json['shotsHit']),
      shotsFired: _asInt(json['shotsFired']),
      scopedKills: _asInt(json['scopedKills']),
      spawns: _asInt(json['spawns']),
      timeEquipped: _asInt(json['timeEquipped']),
    );
  }
}

class VehicleStat {
  final String type;
  final String vehicleName;
  final String image;
  final String altImage;
  final String id;
  final int kills;
  final double killsPerMinute;
  final int damage;
  final int spawns;
  final int roadKills;
  final int passengerAssists;
  final int multiKills;
  final int distanceTraveled;
  final int driverAssists;
  final int vehiclesDestroyedWith;
  final int assists;
  final int damageTo;
  final int destroyed;
  final int timeIn;

  VehicleStat({
    required this.type,
    required this.vehicleName,
    required this.image,
    required this.altImage,
    required this.id,
    required this.kills,
    required this.killsPerMinute,
    required this.damage,
    required this.spawns,
    required this.roadKills,
    required this.passengerAssists,
    required this.multiKills,
    required this.distanceTraveled,
    required this.driverAssists,
    required this.vehiclesDestroyedWith,
    required this.assists,
    required this.damageTo,
    required this.destroyed,
    required this.timeIn,
  });

  factory VehicleStat.fromJson(Map<String, dynamic> json) {
    return VehicleStat(
      type: _asString(json['type']),
      vehicleName: _asString(json['vehicleName']),
      image: _asString(json['image']),
      altImage: _asString(json['altImage']),
      id: _asString(json['id']),
      kills: _asInt(json['kills']),
      killsPerMinute: _asDouble(json['killsPerMinute']),
      damage: _asInt(json['damage']),
      spawns: _asInt(json['spawns']),
      roadKills: _asInt(json['roadKills']),
      passengerAssists: _asInt(json['passengerAssists']),
      multiKills: _asInt(json['multiKills']),
      distanceTraveled: _asInt(json['distanceTraveled']),
      driverAssists: _asInt(json['driverAssists']),
      vehiclesDestroyedWith: _asInt(json['vehiclesDestroyedWith']),
      assists: _asInt(json['assists']),
      damageTo: _asInt(json['damageTo']),
      destroyed: _asInt(json['destroyed']),
      timeIn: _asInt(json['timeIn']),
    );
  }
}

class VehicleGroupStat extends VehicleStat {
  final String groupName;

  VehicleGroupStat({
    required this.groupName,
    required super.type,
    required super.vehicleName,
    required super.image,
    required super.altImage,
    required super.id,
    required super.kills,
    required super.killsPerMinute,
    required super.damage,
    required super.spawns,
    required super.roadKills,
    required super.passengerAssists,
    required super.multiKills,
    required super.distanceTraveled,
    required super.driverAssists,
    required super.vehiclesDestroyedWith,
    required super.assists,
    required super.damageTo,
    required super.destroyed,
    required super.timeIn,
  });

  factory VehicleGroupStat.fromJson(Map<String, dynamic> json) {
    return VehicleGroupStat(
      groupName: _asString(json['groupName']),
      type: _asString(json['type']),
      vehicleName: _asString(json['vehicleName']),
      image: _asString(json['image']),
      altImage: _asString(json['altImage']),
      id: _asString(json['id']),
      kills: _asInt(json['kills']),
      killsPerMinute: _asDouble(json['killsPerMinute']),
      damage: _asInt(json['damage']),
      spawns: _asInt(json['spawns']),
      roadKills: _asInt(json['roadKills']),
      passengerAssists: _asInt(json['passengerAssists']),
      multiKills: _asInt(json['multiKills']),
      distanceTraveled: _asInt(json['distanceTraveled']),
      driverAssists: _asInt(json['driverAssists']),
      vehiclesDestroyedWith: _asInt(json['vehiclesDestroyedWith']),
      assists: _asInt(json['assists']),
      damageTo: _asInt(json['damageTo']),
      destroyed: _asInt(json['destroyed']),
      timeIn: _asInt(json['timeIn']),
    );
  }
}

class ClassStat {
  final String className;
  final String image;
  final String altImage;
  final String id;
  final int kills;
  final int deaths;
  final double kpm;
  final double killDeath;
  final int spawns;
  final int score;
  final int assists;
  final int secondsPlayed;

  ClassStat({
    required this.className,
    required this.image,
    required this.altImage,
    required this.id,
    required this.kills,
    required this.deaths,
    required this.kpm,
    required this.killDeath,
    required this.spawns,
    required this.score,
    required this.assists,
    required this.secondsPlayed,
  });

  factory ClassStat.fromJson(Map<String, dynamic> json) {
    return ClassStat(
      className: _asString(json['className']),
      image: _asString(json['image']),
      altImage: _asString(json['altImage']),
      id: _asString(json['id']),
      kills: _asInt(json['kills']),
      deaths: _asInt(json['deaths']),
      kpm: _asDouble(json['kpm']),
      killDeath: _asDouble(json['killDeath']),
      spawns: _asInt(json['spawns']),
      score: _asInt(json['score']),
      assists: _asInt(json['assists']),
      secondsPlayed: _asInt(json['secondsPlayed']),
    );
  }
}

class MapStat {
  final String mapName;
  final String image;
  final String id;
  final int wins;
  final int losses;
  final int matches;
  final double winPercent;
  final int secondsPlayed;

  MapStat({
    required this.mapName,
    required this.image,
    required this.id,
    required this.wins,
    required this.losses,
    required this.matches,
    required this.winPercent,
    required this.secondsPlayed,
  });

  factory MapStat.fromJson(Map<String, dynamic> json) {
    return MapStat(
      mapName: _asString(json['mapName']),
      image: _asString(json['image']),
      id: _asString(json['id']),
      wins: _asInt(json['wins']),
      losses: _asInt(json['losses']),
      matches: _asInt(json['matches']),
      winPercent: _asDouble(json['winPercent']),
      secondsPlayed: _asInt(json['secondsPlayed']),
    );
  }
}

class GameModeStat {
  final String gamemodeName;
  final String image;
  final String altImage;
  final String id;
  final int kills;
  final int deaths;
  final int wins;
  final int losses;
  final double killDeath;
  final double winPercent;
  final int killAssists;
  final int matches;
  final int repairs;
  final int revives;
  final int spots;
  final int objectiveTime;
  final int objectivesCaptured;
  final int objectivesDefended;
  final int scoreIn;
  final int headshotKills;
  final double headshots;
  final double kpm;
  final double dpm;
  final int secondsPlayed;

  GameModeStat({
    required this.gamemodeName,
    required this.image,
    required this.altImage,
    required this.id,
    required this.kills,
    required this.deaths,
    required this.wins,
    required this.losses,
    required this.killDeath,
    required this.winPercent,
    required this.killAssists,
    required this.matches,
    required this.repairs,
    required this.revives,
    required this.spots,
    required this.objectiveTime,
    required this.objectivesCaptured,
    required this.objectivesDefended,
    required this.scoreIn,
    required this.headshotKills,
    required this.headshots,
    required this.kpm,
    required this.dpm,
    required this.secondsPlayed,
  });

  factory GameModeStat.fromJson(Map<String, dynamic> json) {
    return GameModeStat(
      gamemodeName: _asString(json['gamemodeName']),
      image: _asString(json['image']),
      altImage: _asString(json['altImage']),
      id: _asString(json['id']),
      kills: _asInt(json['kills']),
      deaths: _asInt(json['deaths']),
      wins: _asInt(json['wins']),
      losses: _asInt(json['losses']),
      killDeath: _asDouble(json['killDeath']),
      winPercent: _asDouble(json['winPercent']),
      killAssists: _asInt(json['killAssists']),
      matches: _asInt(json['matches']),
      repairs: _asInt(json['repairs']),
      revives: _asInt(json['revives']),
      spots: _asInt(json['spots']),
      objectiveTime: _asInt(json['objectiveTime']),
      objectivesCaptured: _asInt(json['objectivesCaptured']),
      objectivesDefended: _asInt(json['objectivesDefended']),
      scoreIn: _asInt(json['scoreIn']),
      headshotKills: _asInt(json['headshotKills']),
      headshots: _asDouble(json['headshots']),
      kpm: _asDouble(json['kpm']),
      dpm: _asDouble(json['dpm']),
      secondsPlayed: _asInt(json['secondsPlayed']),
    );
  }
}

class GadgetStat {
  final String type;
  final String gadgetName;
  final String image;
  final String id;
  final int kills;
  final int assistsDamage;
  final int assists;
  final int spotAssists;
  final int spots;
  final int spawns;
  final int damage;
  final int uses;
  final int multiKills;
  final int vehiclesDestroyedWith;
  final double kpm;
  final double dpm;
  final int secondsPlayed;

  GadgetStat({
    required this.type,
    required this.gadgetName,
    required this.image,
    required this.id,
    required this.kills,
    required this.assistsDamage,
    required this.assists,
    required this.spotAssists,
    required this.spots,
    required this.spawns,
    required this.damage,
    required this.uses,
    required this.multiKills,
    required this.vehiclesDestroyedWith,
    required this.kpm,
    required this.dpm,
    required this.secondsPlayed,
  });

  factory GadgetStat.fromJson(Map<String, dynamic> json) {
    return GadgetStat(
      type: _asString(json['type']),
      gadgetName: _asString(json['gadgetName']),
      image: _asString(json['image']),
      id: _asString(json['id']),
      kills: _asInt(json['kills']),
      assistsDamage: _asInt(json['assistsDamage']),
      assists: _asInt(json['assists']),
      spotAssists: _asInt(json['spotAssists']),
      spots: _asInt(json['spots']),
      spawns: _asInt(json['spawns']),
      damage: _asInt(json['damage']),
      uses: _asInt(json['uses']),
      multiKills: _asInt(json['multiKills']),
      vehiclesDestroyedWith: _asInt(json['vehiclesDestroyedWith']),
      kpm: _asDouble(json['kpm']),
      dpm: _asDouble(json['dpm']),
      secondsPlayed: _asInt(json['secondsPlayed']),
    );
  }
}

class GadgetGroupStat {
  final String groupName;
  final String id;
  final int kills;
  final int assistsDamage;
  final int assists;
  final int spotAssists;
  final int spots;
  final int spawns;
  final int damage;
  final int uses;
  final int multiKills;
  final int vehiclesDestroyedWith;
  final double kpm;
  final double dpm;
  final int secondsPlayed;

  GadgetGroupStat({
    required this.groupName,
    required this.id,
    required this.kills,
    required this.assistsDamage,
    required this.assists,
    required this.spotAssists,
    required this.spots,
    required this.spawns,
    required this.damage,
    required this.uses,
    required this.multiKills,
    required this.vehiclesDestroyedWith,
    required this.kpm,
    required this.dpm,
    required this.secondsPlayed,
  });

  factory GadgetGroupStat.fromJson(Map<String, dynamic> json) {
    return GadgetGroupStat(
      groupName: _asString(json['groupName']),
      id: _asString(json['id']),
      kills: _asInt(json['kills']),
      assistsDamage: _asInt(json['assistsDamage']),
      assists: _asInt(json['assists']),
      spotAssists: _asInt(json['spotAssists']),
      spots: _asInt(json['spots']),
      spawns: _asInt(json['spawns']),
      damage: _asInt(json['damage']),
      uses: _asInt(json['uses']),
      multiKills: _asInt(json['multiKills']),
      vehiclesDestroyedWith: _asInt(json['vehiclesDestroyedWith']),
      kpm: _asDouble(json['kpm']),
      dpm: _asDouble(json['dpm']),
      secondsPlayed: _asInt(json['secondsPlayed']),
    );
  }
}

class SeasonStats {
  final String seasonId;
  final String season;
  final List<SeasonModeStats> modes;

  SeasonStats({
    required this.seasonId,
    required this.season,
    required this.modes,
  });

  factory SeasonStats.fromJson(Map<String, dynamic> json) {
    return SeasonStats(
      seasonId: _asString(json['seasonId']),
      season: _asString(json['season']),
      modes: _asMapList(json['modes']).map(SeasonModeStats.fromJson).toList(),
    );
  }
}

class SeasonModeStats {
  final String modeId;
  final String mode;
  final int matches;
  final int wins;
  final int losses;
  final int kills;
  final int deaths;
  final double killDeath;
  final int score;
  final int secondsPlayed;
  final String timePlayed;
  final int extractions;

  SeasonModeStats({
    required this.modeId,
    required this.mode,
    required this.matches,
    required this.wins,
    required this.losses,
    required this.kills,
    required this.deaths,
    required this.killDeath,
    required this.score,
    required this.secondsPlayed,
    required this.timePlayed,
    required this.extractions,
  });

  factory SeasonModeStats.fromJson(Map<String, dynamic> json) {
    return SeasonModeStats(
      modeId: _asString(json['modeId']),
      mode: _asString(json['mode']),
      matches: _asInt(json['matches']),
      wins: _asInt(json['wins']),
      losses: _asInt(json['losses']),
      kills: _asInt(json['kills']),
      deaths: _asInt(json['deaths']),
      killDeath: _asDouble(json['killDeath']),
      score: _asInt(json['score']),
      secondsPlayed: _asInt(json['secondsPlayed']),
      timePlayed: _asString(json['timePlayed']),
      extractions: _asInt(json['extractions']),
    );
  }
}

int _asInt(dynamic value) {
  if (value is int) return value;
  if (value is num) return value.toInt();
  if (value is String) return int.tryParse(value) ?? 0;
  return 0;
}

double _asDouble(dynamic value) {
  if (value is double) return value;
  if (value is num) return value.toDouble();

  if (value is String) {
    // remove % e espaços, ex: "33.62%" -> "33.62"
    final cleaned = value.replaceAll('%', '').trim();
    return double.tryParse(cleaned) ?? 0.0;
  }
  return 0.0;
}

String _asString(dynamic value) => value?.toString() ?? '';

bool _asBool(dynamic value) {
  if (value is bool) return value;
  if (value is num) return value != 0;
  if (value is String) return value.toLowerCase() == 'true';
  return false;
}

Map<String, dynamic> _asMap(dynamic value) {
  if (value is Map<String, dynamic>) return value;
  if (value is Map) {
    return value.map((key, val) => MapEntry(key.toString(), val));
  }
  return {};
}

List<Map<String, dynamic>> _asMapList(dynamic value) {
  if (value is! List) return [];
  return value.whereType<Map>().map((e) => _asMap(e)).toList();
}

Map<String, int> _asIntMap(dynamic value) {
  final map = _asMap(value);
  return map.map((key, val) => MapEntry(key, _asInt(val)));
}
