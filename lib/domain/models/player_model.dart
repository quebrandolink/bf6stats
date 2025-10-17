// ignore_for_file: public_member_api_docs, sort_constructors_first
class Player {
  final String? personaId;
  final String? nucleusId;
  final String? platformId;
  final String? platform;
  final String? name;

  Player({
    this.personaId,
    this.nucleusId,
    this.platformId,
    this.platform,
    this.name,
  });

  factory Player.fromJson(Map<String, dynamic> json) {
    return Player(
      personaId: json['personaId']?.toString(),
      nucleusId: json['nucleusId']?.toString(),
      platformId: json['platformId']?.toString(),
      platform: json['platform'],
      name: json['name'],
    );
  }

  @override
  String toString() {
    return 'Player(personaId: $personaId, nucleusId: $nucleusId, platformId: $platformId, platform: $platform, name: $name)';
  }
}
