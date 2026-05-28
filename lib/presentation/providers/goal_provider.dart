import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../core/constants/app_constants.dart';

class GoalProvider extends ChangeNotifier {
  final SharedPreferences _prefs;

  int _dailyWaterGoal = AppConstants.dailyWaterGoal;
  int _dailyExerciseGoal = 30;
  int _dailyStepGoal = 8000;

  GoalProvider(this._prefs) {
    _loadGoals();
  }

  int get dailyWaterGoal => _dailyWaterGoal;
  int get dailyExerciseGoal => _dailyExerciseGoal;
  int get dailyStepGoal => _dailyStepGoal;

  Future<void> _loadGoals() async {
    _dailyWaterGoal = _prefs.getInt('daily_water_goal') ?? AppConstants.dailyWaterGoal;
    _dailyExerciseGoal = _prefs.getInt('daily_exercise_goal') ?? 30;
    _dailyStepGoal = _prefs.getInt('daily_step_goal') ?? 8000;
    notifyListeners();
  }

  Future<void> updateWaterGoal(int goal) async {
    _dailyWaterGoal = goal;
    await _prefs.setInt('daily_water_goal', goal);
    notifyListeners();
  }

  Future<void> updateExerciseGoal(int minutes) async {
    _dailyExerciseGoal = minutes;
    await _prefs.setInt('daily_exercise_goal', minutes);
    notifyListeners();
  }

  Future<void> updateStepGoal(int steps) async {
    _dailyStepGoal = steps;
    await _prefs.setInt('daily_step_goal', steps);
    notifyListeners();
  }
}
