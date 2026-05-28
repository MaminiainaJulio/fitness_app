import 'package:shared_preferences/shared_preferences.dart';

class WaterRepository {
  final SharedPreferences _prefs;
  static const String _waterKeyPrefix = 'water_';
  
  WaterRepository(this._prefs);
  
  Future<int> getWaterIntake(DateTime date) async {
    final key = _getKey(date);
    return _prefs.getInt(key) ?? 0;
  }
  
  Future<void> saveWaterIntake(DateTime date, int glasses) async {
    final key = _getKey(date);
    await _prefs.setInt(key, glasses);
  }
  
  Future<void> addGlass(DateTime date) async {
    final current = await getWaterIntake(date);
    await saveWaterIntake(date, current + 1);
  }
  
  Future<void> resetDay(DateTime date) async {
    await saveWaterIntake(date, 0);
  }
  
  Future<Map<DateTime, int>> getWeekHistory() async {
    final Map<DateTime, int> history = {};
    final now = DateTime.now();
    
    for (int i = 6; i >= 0; i--) {
      final date = now.subtract(Duration(days: i));
      final intake = await getWaterIntake(date);
      history[date] = intake;
    }
    
    return history;
  }
  
  String _getKey(DateTime date) {
    return '$_waterKeyPrefix${date.year}_${date.month}_${date.day}';
  }
}