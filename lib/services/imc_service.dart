import 'package:shared_preferences/shared_preferences.dart';

class ImcService {
  Future<void> saveImc(double poids, double taille, DateTime date) async {
    final prefs = await SharedPreferences.getInstance();
    String key = 'imc_${date.toIso8601String().split('T')[0]}';
    await prefs.setString(key, '$poids:$taille');
  }

  Future<Map<DateTime, double>> getHistoriqueImc() async {
    final prefs = await SharedPreferences.getInstance();
    final keys = prefs.getKeys();
    Map<DateTime, double> historique = {};
    for (String key in keys) {
      if (key.startsWith('imc_')) {
        DateTime date = DateTime.parse(key.substring(4));
        String? value = prefs.getString(key);
        if (value != null) {
          List<String> parts = value.split(':');
          double poids = double.parse(parts[0]);
          double taille = double.parse(parts[1]);
          historique[date] = poids / (taille * taille);
        }
      }
    }
    return historique;
  }
}