import 'dart:async';
import 'package:flutter/material.dart';

class StopwatchProvider extends ChangeNotifier {
  Duration _duration = Duration.zero;
  Timer? _timer;
  bool _isRunning = false;
  final List<Duration> _laps = [];
  
  Duration get duration => _duration;
  bool get isRunning => _isRunning;
  List<Duration> get laps => _laps;
  
  String get formattedTime {
    String twoDigits(int n) => n.toString().padLeft(2, '0');
    final hours = twoDigits(_duration.inHours);
    final minutes = twoDigits(_duration.inMinutes.remainder(60));
    final seconds = twoDigits(_duration.inSeconds.remainder(60));
    
    if (_duration.inHours > 0) {
      return '$hours:$minutes:$seconds';
    }
    return '$minutes:$seconds';
  }
  
  void start() {
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      _duration = const Duration(seconds: 1) + _duration;
      notifyListeners();
    });
    _isRunning = true;
    notifyListeners();
  }
  
  void pause() {
    _timer?.cancel();
    _isRunning = false;
    notifyListeners();
  }
  
  void reset() {
    _timer?.cancel();
    _duration = Duration.zero;
    _isRunning = false;
    _laps.clear();
    notifyListeners();
  }
  
  void addLap() {
    _laps.add(_duration);
    notifyListeners();
  }
  
  void resetLaps() {
    _laps.clear();
    notifyListeners();
  }
  
  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }
}