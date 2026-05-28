import 'package:flutter/material.dart' hide Badge;
import '../../data/repositories/badge_repository.dart';
import '../../data/repositories/exercise_repository.dart';
import '../../data/repositories/water_repository.dart';
import '../../data/models/badge.dart';
import '../../core/constants/achievement_constants.dart';

class MotivationProvider extends ChangeNotifier {
  final BadgeRepository _badgeRepository;
  final ExerciseRepository _exerciseRepository;
  final WaterRepository _waterRepository;
  
  List<Badge> _badges = [];
  int _totalPoints = 0;
  int _currentStreak = 0;
  int _bestStreak = 0;
  bool _isLoading = false;
  
  MotivationProvider(
    this._badgeRepository,
    this._exerciseRepository,
    this._waterRepository,
  ) {
    loadUserData();
  }
  
  List<Badge> get badges => _badges;
  int get totalPoints => _totalPoints;
  int get currentStreak => _currentStreak;
  int get bestStreak => _bestStreak;
  bool get isLoading => _isLoading;
  
  List<Badge> get recentBadges {
    return _badges.where((b) => b.isUnlocked).toList()
      ..sort((a, b) => b.unlockedAt.compareTo(a.unlockedAt));
  }
  
  List<Badge> get lockedBadges {
    return _badges.where((b) => !b.isUnlocked).toList();
  }
  
  Future<void> loadUserData() async {
    _setLoading(true);
    try {
      _badges = await _badgeRepository.getBadges();
      _totalPoints = await _badgeRepository.getTotalPoints();
      await _calculateStreak();
    } catch (e) {
      debugPrint('Erreur chargement données: $e');
    } finally {
      _setLoading(false);
    }
  }
  
  Future<void> _calculateStreak() async {
    // Logique de calcul de série quotidienne
    _currentStreak = 0;
    DateTime date = DateTime.now();
    
    while (true) {
      final hasActivity = await _hasActivityOnDate(date);
      if (!hasActivity) break;
      _currentStreak++;
      date = date.subtract(const Duration(days: 1));
    }
    
    if (_currentStreak > _bestStreak) {
      _bestStreak = _currentStreak;
    }
  }
  
  Future<bool> _hasActivityOnDate(DateTime date) async {
    final exercises = await _exerciseRepository.getExercisesByDate(date);
    final water = await _waterRepository.getWaterIntake(date);
    return exercises.isNotEmpty || water > 0;
  }
  
  Future<void> checkAndUnlockBadges() async {
    final newBadges = <Badge>[];
    
    // Vérifier badges hydratation
    final totalWater = await _getTotalWaterIntake();
    final waterStreak = await _getWaterStreak();
    
    if (totalWater >= 100 && !await _badgeRepository.hasBadge('aquaman')) {
      newBadges.add(_createBadge('aquaman', AchievementConstants.hydrationBadges['aquaman']!));
    }
    
    if (waterStreak >= 3 && !await _badgeRepository.hasBadge('hydrated')) {
      newBadges.add(_createBadge('hydrated', AchievementConstants.hydrationBadges['hydrated']!));
    }
    
    // Vérifier badges exercice
    final totalExercises = await _getTotalExercises();
    final totalExerciseMinutes = await _getTotalExerciseMinutes();
    
    if (totalExercises >= 1 && !await _badgeRepository.hasBadge('first_step')) {
      newBadges.add(_createBadge('first_step', AchievementConstants.exerciseBadges['first_step']!));
    }
    
    if (totalExerciseMinutes >= 3000 && !await _badgeRepository.hasBadge('gym_rat')) {
      newBadges.add(_createBadge('gym_rat', AchievementConstants.exerciseBadges['gym_rat']!));
    }
    
    // Vérifier badges série
    if (_currentStreak >= 7 && !await _badgeRepository.hasBadge('rookie')) {
      newBadges.add(_createBadge('rookie', AchievementConstants.streakBadges['rookie']!));
    }
    
    if (_currentStreak >= 30 && !await _badgeRepository.hasBadge('dedicated')) {
      newBadges.add(_createBadge('dedicated', AchievementConstants.streakBadges['dedicated']!));
    }
    
    // Sauvegarder les nouveaux badges
    for (var badge in newBadges) {
      await _badgeRepository.saveBadge(badge);
      await _badgeRepository.addPoints(badge.points);
      _badges.add(badge);
      _totalPoints += badge.points;
    }
    
    if (newBadges.isNotEmpty) {
      notifyListeners();
    }
  }
  
  Badge _createBadge(String id, Map<String, dynamic> template) {
    return Badge.createFromTemplate(id, template, DateTime.now());
  }
  
  Future<int> _getTotalWaterIntake() async {
    final history = await _waterRepository.getWeekHistory();
    return history.values.fold<int>(0, (sum, glasses) => sum + glasses);
  }
  
  Future<int> _getWaterStreak() async {
    final history = await _waterRepository.getWeekHistory();
    var streak = 0;
    final days = history.keys.toList()..sort();
    for (var date in days.reversed) {
      if ((history[date] ?? 0) >= 6) {
        streak += 1;
      } else {
        break;
      }
    }
    return streak;
  }
  
  Future<int> _getTotalExercises() async {
    final exercises = await _exerciseRepository.getAllExercises();
    return exercises.length;
  }
  
  Future<int> _getTotalExerciseMinutes() async {
    final exercises = await _exerciseRepository.getAllExercises();
    return exercises
        .map((e) => e.durationMinutes)
        .fold<int>(0, (sum, duration) => sum + duration);
  }
  
  void _setLoading(bool loading) {
    _isLoading = loading;
    notifyListeners();
  }
}