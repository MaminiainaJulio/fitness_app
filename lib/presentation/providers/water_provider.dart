import 'package:flutter/material.dart';
import '../../data/repositories/water_repository.dart';

class WaterProvider extends ChangeNotifier {
  final WaterRepository _repository;
  
  int _currentGlasses = 0;
  DateTime _currentDate = DateTime.now();
  bool _isLoading = false;
  String? _error;
  
  WaterProvider(this._repository) {
    loadTodayIntake();
  }
  
  int get currentGlasses => _currentGlasses;
  DateTime get currentDate => _currentDate;
  bool get isLoading => _isLoading;
  String? get error => _error;
  int get goal => 6;
  double get progress => _currentGlasses / goal;
  bool get isGoalReached => _currentGlasses >= goal;
  
  Future<void> loadTodayIntake() async {
    _setLoading(true);
    try {
      _currentGlasses = await _repository.getWaterIntake(_currentDate);
      _error = null;
    } catch (e) {
      _error = e.toString();
    } finally {
      _setLoading(false);
    }
  }
  
  Future<void> loadDateIntake(DateTime date) async {
    _currentDate = date;
    await loadTodayIntake();
  }
  
  Future<bool> addGlass() async {
    if (_currentGlasses >= goal) {
      _error = 'Objectif déjà atteint pour aujourd\'hui !';
      notifyListeners();
      return false;
    }
    
    _setLoading(true);
    try {
      await _repository.addGlass(_currentDate);
      await loadTodayIntake();
      return true;
    } catch (e) {
      _error = e.toString();
      return false;
    } finally {
      _setLoading(false);
    }
  }
  
  Future<bool> resetToday() async {
    _setLoading(true);
    try {
      await _repository.resetDay(_currentDate);
      await loadTodayIntake();
      return true;
    } catch (e) {
      _error = e.toString();
      return false;
    } finally {
      _setLoading(false);
    }
  }

  Future<Map<DateTime, int>> getWeekHistory() async {
    return await _repository.getWeekHistory();
  }
  
  void _setLoading(bool loading) {
    _isLoading = loading;
    notifyListeners();
  }
}