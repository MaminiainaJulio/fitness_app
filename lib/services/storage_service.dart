import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';
import '../models/exercice.dart';

class StorageService {
  static const String _exercicesKey = 'exercices';
  static const String _hydratationKey = 'hydratation';

  Future<void> saveExercices(List<Exercice> exercices) async {
    final prefs = await SharedPreferences.getInstance();
    List<String> exercicesJson = exercices.map((e) => jsonEncode(e.toJson())).toList();
    await prefs.setStringList(_exercicesKey, exercicesJson);
  }

  Future<List<Exercice>> loadExercices() async {
    final prefs = await SharedPreferences.getInstance();
    List<String>? exercicesJson = prefs.getStringList(_exercicesKey);
    if (exercicesJson == null) return [];
    return exercicesJson.map((jsonStr) => Exercice.fromJson(jsonDecode(jsonStr))).toList();
  }

  Future<void> saveHydratation(int verres, DateTime date) async {
    final prefs = await SharedPreferences.getInstance();
    String key = '$_hydratationKey${date.toIso8601String().split('T')[0]}';
    await prefs.setInt(key, verres);
  }

  Future<int> loadHydratation(DateTime date) async {
    final prefs = await SharedPreferences.getInstance();
    String key = '$_hydratationKey${date.toIso8601String().split('T')[0]}';
    return prefs.getInt(key) ?? 0;
  }
}