import 'package:flutter/material.dart';

class Challenge {
  final String id;
  final String title;
  final String description;
  int progress;
  final int target;
  bool isCompleted;

  Challenge({
    required this.id,
    required this.title,
    required this.description,
    required this.progress,
    required this.target,
    this.isCompleted = false,
  });
}

class ChallengeProvider extends ChangeNotifier {
  final List<Challenge> _challenges = [
    Challenge(
      id: 'hydration_boost',
      title: 'Hydratation +',
      description: 'Boire 6 verres d\'eau pendant 5 jours.',
      progress: 2,
      target: 5,
    ),
    Challenge(
      id: 'daily_move',
      title: 'Bouge chaque jour',
      description: 'Atteindre 30 minutes d\'activité pendant 3 jours.',
      progress: 1,
      target: 3,
    ),
    Challenge(
      id: 'week_streak',
      title: 'Série hebdomadaire',
      description: '10 jours consécutifs avec au moins une séance.',
      progress: 6,
      target: 10,
    ),
  ];

  List<Challenge> get challenges => List.unmodifiable(_challenges);

  void incrementProgress(String challengeId, int amount) {
    final challenge = _challenges.firstWhere((c) => c.id == challengeId, orElse: () => throw ArgumentError('Challenge non trouvé'));
    if (challenge.isCompleted) return;

    challenge.progress = (challenge.progress + amount).clamp(0, challenge.target);
    if (challenge.progress >= challenge.target) {
      challenge.isCompleted = true;
    }
    notifyListeners();
  }

  void completeChallenge(String challengeId) {
    final challenge = _challenges.firstWhere((c) => c.id == challengeId, orElse: () => throw ArgumentError('Challenge non trouvé'));
    challenge.progress = challenge.target;
    challenge.isCompleted = true;
    notifyListeners();
  }
}
