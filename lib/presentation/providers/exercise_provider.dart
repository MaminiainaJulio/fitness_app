import 'package:flutter/foundation.dart';
import '../../data/models/exercise_record.dart';
import '../../data/repositories/exercise_repository.dart';

class ExerciseProvider extends ChangeNotifier {
  final ExerciseRepository _repository;
  List<ExerciseRecord> _exercises = [];
  bool _isLoading = false;

  ExerciseProvider(this._repository) {
    loadExercises();
  }

  List<ExerciseRecord> get exercises => List.unmodifiable(_exercises);
  bool get isLoading => _isLoading;
  int get totalExercises => _exercises.length;
  int get totalDuration => _exercises.fold(0, (sum, exercise) => sum + exercise.durationMinutes);

  Map<DateTime, int> get weeklyExerciseHistory {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final history = <DateTime, int>{};

    for (int i = 6; i >= 0; i--) {
      final day = today.subtract(Duration(days: i));
      history[day] = 0;
    }

    for (final record in _exercises) {
      final day = DateTime(record.date.year, record.date.month, record.date.day);
      if (history.containsKey(day)) {
        history[day] = history[day]! + record.durationMinutes;
      }
    }

    return history;
  }

  Future<void> loadExercises() async {
    _isLoading = true;
    notifyListeners();

    _exercises = await _repository.getAllExercises();
    _isLoading = false;
    notifyListeners();
  }

  Future<bool> addExercise(ExerciseRecord exercise) async {
    await _repository.addExercise(exercise);
    await loadExercises();
    return true;
  }

  Future<void> updateExercise(ExerciseRecord exercise) async {
    await _repository.updateExercise(exercise);
    await loadExercises();
  }

  Future<void> deleteExercise(String id) async {
    await _repository.deleteExercise(id);
    await loadExercises();
  }
}
