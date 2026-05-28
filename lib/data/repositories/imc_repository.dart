import 'package:shared_preferences/shared_preferences.dart';

class ImcRepository {
  final SharedPreferences _prefs;
  static const String _imcKeyPrefix = 'imc_';
  
  ImcRepository(this._prefs);
  
  Future<void> saveImc(DateTime date, double weight, double height) async {
    final key = _getKey(date);
    await _prefs.setString(key, '$weight:$height');
  }
  
  Future<Map<String, double>?> getImc(DateTime date) async {
    final key = _getKey(date);
    final String? data = _prefs.getString(key);
    
    if (data == null) return null;
    
    final parts = data.split(':');
    return {
      'weight': double.parse(parts[0]),
      'height': double.parse(parts[1]),
    };
  }
  
  Future<double?> calculateImc(DateTime date) async {
    final data = await getImc(date);
    if (data == null) return null;
    
    final weight = data['weight']!;
    final height = data['height']!;
    
    return weight / (height * height);
  }
  
  Future<Map<DateTime, double>> getImcHistory() async {
    final Map<DateTime, double> history = {};
    final keys = _prefs.getKeys();
    
    for (String key in keys) {
      if (key.startsWith(_imcKeyPrefix)) {
        final dateStr = key.substring(_imcKeyPrefix.length);
        final date = DateTime.parse(dateStr);
        final imc = await calculateImc(date);
        if (imc != null) {
          history[date] = imc;
        }
      }
    }
    
    return history;
  }
  
  String _getKey(DateTime date) {
    return '$_imcKeyPrefix${date.toIso8601String().split('T')[0]}';
  }
}