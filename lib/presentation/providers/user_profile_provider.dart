import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class UserProfileProvider extends ChangeNotifier {
  final SharedPreferences _prefs;

  String _name = 'Utilisateur';
  int _age = 28;
  double _weight = 70.0;
  double _height = 1.75;
  String _goal = 'Conserver ma forme';

  UserProfileProvider(this._prefs) {
    _loadProfile();
  }

  String get name => _name;
  int get age => _age;
  double get weight => _weight;
  double get height => _height;
  String get goal => _goal;

  double get bmi {
    if (_height <= 0) return 0;
    return _weight / (_height * _height);
  }

  String get bmiCategory {
    if (bmi < 18.5) return 'Insuffisance pondérale';
    if (bmi < 25) return 'Poids normal';
    if (bmi < 30) return 'Surpoids';
    return 'Obésité';
  }

  Future<void> _loadProfile() async {
    _name = _prefs.getString('profile_name') ?? 'Utilisateur';
    _age = _prefs.getInt('profile_age') ?? 28;
    _weight = _prefs.getDouble('profile_weight') ?? 70.0;
    _height = _prefs.getDouble('profile_height') ?? 1.75;
    _goal = _prefs.getString('profile_goal') ?? 'Conserver ma forme';
    notifyListeners();
  }

  Future<void> updateProfile({
    String? name,
    int? age,
    double? weight,
    double? height,
    String? goal,
  }) async {
    if (name != null) {
      _name = name;
      await _prefs.setString('profile_name', name);
    }
    if (age != null) {
      _age = age;
      await _prefs.setInt('profile_age', age);
    }
    if (weight != null) {
      _weight = weight;
      await _prefs.setDouble('profile_weight', weight);
    }
    if (height != null) {
      _height = height;
      await _prefs.setDouble('profile_height', height);
    }
    if (goal != null) {
      _goal = goal;
      await _prefs.setString('profile_goal', goal);
    }

    notifyListeners();
  }
}
