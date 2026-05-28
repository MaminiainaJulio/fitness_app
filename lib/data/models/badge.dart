import 'package:flutter/material.dart';
import 'package:equatable/equatable.dart';

enum BadgeType { hydration, exercise, imc, streak, special }

const _badgeIcons = {
  'aquaman': Icons.water_drop,
  'hydrated': Icons.opacity,
  'first_step': Icons.directions_run,
  'gym_rat': Icons.fitness_center,
  'rookie': Icons.emoji_events,
  'dedicated': Icons.star,
};

class Badge extends Equatable {
  final String id;
  final String name;
  final String description;
  final IconData icon;
  final BadgeType type;
  final int requirement;
  final int points;
  final DateTime unlockedAt;
  final bool isUnlocked;
  
  const Badge({
    required this.id,
    required this.name,
    required this.description,
    required this.icon,
    required this.type,
    required this.requirement,
    required this.points,
    required this.unlockedAt,
    required this.isUnlocked,
  });
  
  factory Badge.fromJson(Map<String, dynamic> json) {
    return Badge(
      id: json['id'],
      name: json['name'],
      description: json['description'],
      icon: _badgeIcons[json['id']] ?? Icons.flag,
      type: BadgeType.values[json['type']],
      requirement: json['requirement'],
      points: json['points'],
      unlockedAt: DateTime.parse(json['unlockedAt']),
      isUnlocked: json['isUnlocked'],
    );
  }
  
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'description': description,
      'iconCodePoint': icon.codePoint,
      'type': type.index,
      'requirement': requirement,
      'points': points,
      'unlockedAt': unlockedAt.toIso8601String(),
      'isUnlocked': isUnlocked,
    };
  }
  
  factory Badge.createFromTemplate(String id, Map<String, dynamic> template, DateTime unlockedAt) {
    return Badge(
      id: id,
      name: template['name'],
      description: template['description'],
      icon: template['icon'],
      type: _getBadgeType(id),
      requirement: template['requirement'],
      points: template['points'],
      unlockedAt: unlockedAt,
      isUnlocked: true,
    );
  }
  
  static BadgeType _getBadgeType(String id) {
    if (id.contains('water') || id.contains('drop')) return BadgeType.hydration;
    if (id.contains('exercise') || id.contains('step') || id.contains('gym')) return BadgeType.exercise;
    if (id.contains('weight')) return BadgeType.imc;
    if (id.contains('streak') || id.contains('rookie') || id.contains('legendary')) return BadgeType.streak;
    return BadgeType.special;
  }
  
  @override
  List<Object?> get props => [id, name, isUnlocked];
}