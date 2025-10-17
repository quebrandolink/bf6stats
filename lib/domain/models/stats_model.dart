// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'player_model.dart';

class PlayerStats {
  final List<StatCategory> categories;
  final Player player;

  PlayerStats({required this.categories, required this.player});

  factory PlayerStats.fromJson(Map<String, dynamic> json) {
    return PlayerStats(
      categories: (json['categories'] as List)
          .map((category) => StatCategory.fromJson(category))
          .toList(),
      player: Player.fromJson(json['player']),
    );
  }

  @override
  String toString() => 'PlayerStats(categories: $categories, player: $player)';
}

class StatCategory {
  final String catName;
  final List<StatField> catFields;

  StatCategory({required this.catName, required this.catFields});

  factory StatCategory.fromJson(Map<String, dynamic> json) {
    return StatCategory(
      catName: json['catName'] ?? '',
      catFields: (json['catFields'] as List)
          .map((field) => StatField.fromJson(field))
          .toList(),
    );
  }

  @override
  String toString() => 'StatCategory(catName: $catName, catFields: $catFields)';
}

class StatField {
  final String name;
  final String value;
  final List<StatFieldInfo> fields;

  StatField({required this.name, required this.value, required this.fields});

  factory StatField.fromJson(Map<String, dynamic> json) {
    return StatField(
      name: json['name'] ?? '',
      value: json['value']?.toString() ?? '',
      fields: (json['fields'] as List)
          .map((field) => StatFieldInfo.fromJson(field))
          .toList(),
    );
  }

  @override
  String toString() => 'StatField(name: $name, value: $value, fields: $fields)';
}

class StatFieldInfo {
  final String name;
  final String value;

  StatFieldInfo({required this.name, required this.value});

  factory StatFieldInfo.fromJson(Map<String, dynamic> json) {
    return StatFieldInfo(name: json['name'] ?? '', value: json['value'] ?? '');
  }

  @override
  String toString() => 'StatFieldInfo(name: $name, value: $value)';
}
