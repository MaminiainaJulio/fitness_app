import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/exercise_record.dart';

class ExerciseRepository {
  static const String _exercisesKey = 'exercises';
  
  final SharedPreferences _prefs;
  
  ExerciseRepository(this._prefs);
  
  // CRUD Operations
  Future<List<ExerciseRecord>> getAllExercises() async {
    final String? exercisesJson = _prefs.getString(_exercisesKey);
    if (exercisesJson == null) return [];
    
    final List<dynamic> decoded = jsonDecode(exercisesJson);
    return decoded.map((json) => ExerciseRecord.fromJson(json)).toList();
  }
  
  Future<void> addExercise(ExerciseRecord exercise) async {
    final exercises = await getAllExercises();
    exercises.add(exercise);
    await _saveExercises(exercises);
  }
  
  Future<void> updateExercise(ExerciseRecord exercise) async {
    final exercises = await getAllExercises();
    final index = exercises.indexWhere((e) => e.id == exercise.id);
    if (index != -1) {
      exercises[index] = exercise;
      await _saveExercises(exercises);
    }
  }
  
  Future<void> deleteExercise(String id) async {
    final exercises = await getAllExercises();
    exercises.removeWhere((e) => e.id == id);
    await _saveExercises(exercises);
  }
  
  Future<List<ExerciseRecord>> getExercisesByDate(DateTime date) async {
    final exercises = await getAllExercises();
    return exercises.where((e) => 
      e.date.year == date.year && 
      e.date.month == date.month && 
      e.date.day == date.day
    ).toList();
  }
  
  Future<int> getTotalDurationThisWeek() async {
    final exercises = await getAllExercises();
    final now = DateTime.now();
    final weekAgo = now.subtract(const Duration(days: 7));
    
    return exercises
        .where((e) => e.date.isAfter(weekAgo))
        .map((e) => e.durationMinutes)
        .fold<int>(0, (sum, duration) => sum + duration);
  }
  
  Future<void> _saveExercises(List<ExerciseRecord> exercises) async {
    final List<Map<String, dynamic>> exercisesMap = 
        exercises.map((e) => e.toJson()).toList();
    await _prefs.setString(_exercisesKey, jsonEncode(exercisesMap));
  }
}