import 'package:flutter/material.dart';
import '../../data/repositories/imc_repository.dart';

class ImcProvider extends ChangeNotifier {
  final ImcRepository _repository;
  
  double? _currentImc;
  DateTime _currentDate = DateTime.now();
  bool _isLoading = false;
  String? _error;
  
  ImcProvider(this._repository);
  
  double? get currentImc => _currentImc;
  DateTime get currentDate => _currentDate;
  bool get isLoading => _isLoading;
  String? get error => _error;
  
  String get imcInterpretation {
    if (_currentImc == null) return 'Non calculé';
    if (_currentImc! < 18.5) return 'Insuffisance pondérale';
    if (_currentImc! < 25) return 'Poids normal';
    if (_currentImc! < 30) return 'Surpoids';
    return 'Obésité';
  }
  
  Color get imcColor {
    if (_currentImc == null) return Colors.grey;
    if (_currentImc! < 18.5) return Colors.orange;
    if (_currentImc! < 25) return Colors.green;
    if (_currentImc! < 30) return Colors.orange;
    return Colors.red;
  }
  
  Future<bool> calculateAndSaveImc(double weight, double height) async {
    _setLoading(true);
    try {
      final imc = weight / (height * height);
      await _repository.saveImc(_currentDate, weight, height);
      _currentImc = imc;
      _error = null;
      return true;
    } catch (e) {
      _error = e.toString();
      return false;
    } finally {
      _setLoading(false);
    }
  }
  
  Future<void> loadImcForDate(DateTime date) async {
    _currentDate = date;
    _setLoading(true);
    try {
      _currentImc = await _repository.calculateImc(date);
      _error = null;
    } catch (e) {
      _error = e.toString();
    } finally {
      _setLoading(false);
    }
  }
  
  void _setLoading(bool loading) {
    _isLoading = loading;
    notifyListeners();
  }
}