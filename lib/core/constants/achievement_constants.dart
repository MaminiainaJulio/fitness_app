import 'package:flutter/material.dart';

class AchievementConstants {
  static final Map<String, Map<String, dynamic>> hydrationBadges = {
    'aquaman': {
      'name': 'Aquaman',
      'description': 'Atteignez 100 verres d’eau consommés.',
      'icon': Icons.water_drop,
      'requirement': 100,
      'points': 25,
    },
    'hydrated': {
      'name': 'Hydraté',
      'description': 'Maintenez une bonne hydratation pendant 3 jours.',
      'icon': Icons.opacity,
      'requirement': 3,
      'points': 15,
    },
  };

  static final Map<String, Map<String, dynamic>> exerciseBadges = {
    'first_step': {
      'name': 'Premier pas',
      'description': 'Enregistrez votre premier exercice.',
      'icon': Icons.directions_run,
      'requirement': 1,
      'points': 20,
    },
    'gym_rat': {
      'name': 'Fanatique de gym',
      'description': 'Atteignez 3000 minutes d’exercice.',
      'icon': Icons.fitness_center,
      'requirement': 3000,
      'points': 40,
    },
  };

  static final Map<String, Map<String, dynamic>> streakBadges = {
    'rookie': {
      'name': 'Rookie',
      'description': 'Restez actif pendant 7 jours consécutifs.',
      'icon': Icons.emoji_events,
      'requirement': 7,
      'points': 30,
    },
    'dedicated': {
      'name': 'Dédié',
      'description': 'Maintenez une série de 30 jours.',
      'icon': Icons.star,
      'requirement': 30,
      'points': 60,
    },
  };

  static const List<Map<String, String>> motivationalMessages = [
    {
      'message': 'Chaque petite victoire vous rapproche de votre objectif.',
    },
    {
      'message': 'La constance aujourd’hui crée la force de demain.',
    },
    {
      'message': 'Vous êtes plus proche que vous ne le pensez.',
    },
  ];
}
